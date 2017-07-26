From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld-wrapper incurs 10 second overhead per link for large projects
Date: Wed, 26 Jul 2017 01:04:51 +0000
Message-ID: <27609.c317916623@nixpkgs.nixlore.dev>
In-Reply-To: <27609@nixpkgs.nixlore.dev>
References: <27609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27609#issuecomment-317916623
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Thanks, I'll test your change.

One one problem is that already the `stat()`ing of 160k files in bash (400 `-L` times 400 `-l`, for my 400 Haskell library dependencies) in the `[ -f "$i/lib$j.so" ]` loop takes almost 1 second, and thus still a significant amount of time.

A faster way to do it is how `ld.gold` does it: Listing directory contents instead of lots of stat()s.
That scales linearly with the number of `-l`s, instead of quadratic with `-L * -l`.

Thus I propose, in the spirit of @ryantrinkle's fix for the older 3-minute issue, the following C++ solution that finds the RPATH 50x faster (in `28 ms` vs the 1 second number):

(Edit: [Slightly improved version maintained at this gist](https://gist.github.com/nh2/fd4dfc126db93da9d6f3e3566b27b824))
```c++
// find_libdirs: Searches for given .so/.a library names a given list of dirs.
//
// These environment variables need to be set:
// * $libPath - The list of dirs do search in
// * $libs    - The library names
//
// Arguments:
// * the extension to use (e.g. ".a" or ".so")
//
// Outputs the first occurrence of each entry $dir in $libPath
// that conains at least one $libname of the given $libs.
//
// For example, it outputs $dir if $dir/lib${libname}.a exists.

#include <cstdlib>
#include <experimental/filesystem>
#include <iostream>
#include <iterator>
#include <set>
#include <sstream>
#include <string>
#include <vector>

using namespace std;

namespace fs = std::experimental::filesystem;


// String splitting implementation from https://stackoverflow.com/a/236803/263061
template<typename Out>
void split(const string &s, char delim, Out result, bool skip_empty=true) {
    stringstream ss;
    ss.str(s);
    string item;
    while (getline(ss, item, delim)) {
        if (skip_empty && item.empty()) continue;
        *(result++) = item;
    }
}


vector<string> split(const string &s, char delim, bool skip_empty=true) {
    vector<string> elems;
    split(s, delim, back_inserter(elems));
    return elems;
}


int main(int argc, char const *argv[])
{
    // Parse args
    if (argc < 2) {
        cerr << "Usage: find_libdirs .extension" << endl;
        cerr << endl;
        cerr << "Example: find_libdirs .so" << endl;
        exit(EXIT_FAILURE);
    }
    string extensionSuffix = argv[1];

    // Get env vars
    char *libPath_ptr = getenv("libPath");
    char *libs_ptr = getenv("libs");
    if (!libPath_ptr || !libs_ptr) {
        cerr << "find_libdirs: You must set the $libPath and $libs environment variables" << endl;
        exit(EXIT_FAILURE);
    }

    // Split paths
    vector<string> libPaths = split(libPath_ptr, ' ');
    vector<string> libs = split(libs_ptr, ' ');

    // To print only the first ocurrence of each dir
    set<string> usedDirs;

    // Instead of stat()ing (libPaths * libs) many files, read
    // the directory contents for a much faster implementation,
    // just like `ld.gold` does it.
    for (string & dir : libPaths) {
        if (fs::exists(dir)) {

            set<string> files;
            for (auto & dirent : fs::directory_iterator(dir)) {
                files.insert(dirent.path().filename());
            }

            for (string & libName : libs) {
                bool found = files.find("lib" + libName + extensionSuffix) != files.end();
                if (found) {
                    usedDirs.insert(dir);
                    break; // we want only the first output
                }
            }
        }
    }

    // Output
    for (string const & dir : usedDirs) {
        cout << dir << endl;
    }

    return 0;
}
```
`g++ -O2 -Wall -std=c++17 find_libdirs.cc -lstdc++fs -o find_libdirs`

> Maybe someday we'll be able to shake this bash addiction 😦

@copumpkin Some day ;)
