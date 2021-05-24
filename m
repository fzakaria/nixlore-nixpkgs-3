From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrapper machinery should produce a tiny compiled binary
Date: Mon, 24 May 2021 21:57:44 +0000
Message-ID: <23018.c847364368@nixpkgs.nixlore.dev>
In-Reply-To: <23018@nixpkgs.nixlore.dev>
References: <23018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23018#issuecomment-847364368
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shell script for generating C-wrapper-code:
```sh
# make-c-wrapper.sh EXECUTABLE ARGS
# ARGS:
# --argv0       NAME    : set name of executed process to NAME
#                         (defaults to EXECUTABLE)
# --set         VAR VAL : add VAR with value VAL to the executable’s
#                         environment
# --set-default VAR VAL : like --set, but only adds VAR if not already set in
#                         the environment
# --unset       VAR     : remove VAR from the environment
echo "#include <unistd.h>
#include <stdlib.h>

int main(int argc, char **argv) {"

# We escape C-strings by replacing \ by \\ and " by \":
sanitize_c_string() { sed 's/\\/\\\\/g' | sed 's/"/\\"/g'; };
executable=$(echo $1 | sanitize_c_string)
params=("$@")

for ((n = 1; n < ${#params[*]}; n += 1)); do
    p="${params[$n]}"
    if [[ "$p" == "--set" ]]; then
        key=$(echo "${params[$((n + 1))]}" | sanitize_c_string)
        value=$(echo "${params[$((n + 2))]}" | sanitize_c_string)
        n=$((n + 2))
        echo "    putenv(\"$key=$value\");"
    elif [[ "$p" == "--set-default" ]]; then
        key=$(echo "${params[$((n + 1))]}" | sanitize_c_string)
        value=$(echo "${params[$((n + 2))]}" | sanitize_c_string)
        n=$((n + 2))
        echo "    setenv(\"$key\", \"$value\", 0);"
    elif [[ "$p" == "--unset" ]]; then
        key=$(echo "${params[$((n + 1))]}" | sanitize_c_string)
        echo "    unsetenv(\"$key\");"
        n=$((n + 1))
    elif [[ "$p" == "--argv0" ]]; then
        argv0=$(echo "${params[$((n + 1))]}" | sanitize_c_string)
        n=$((n + 1))
    else
        # Using an error macro, we will make sure the compiler gives an understandable error message
        echo "    #error make-c-wrapper.sh did not understand argument $p"
    fi
done

echo "    argv[0] = \"${argv0:-$executable}\";"
echo "    return execv(\"$executable\", argv);\n}"
```
Example usage:
```sh
$ ./make-c-wrapper.sh /usr/bin/python3 --set HELLO '$WORLD"' --set-default X 1 --unset '_Y'
```
Output:
```c
#include <unistd.h>
#include <stdlib.h>

int main(int argc, char **argv) {
    putenv("HELLO=$WORLD\"");
    setenv("X", "1", 0);
    unsetenv("_Y");
    argv[0] = "/usr/bin/python3";
    return execv("/usr/bin/python3", argv);
}
```
And this could be piped into a compiler like gcc:
```sh
$ ./make-c-wrapper.sh /usr/bin/python3 --set HELLO '$WORLD"' --set-default X 1 --unset '_Y' | gcc -x c -o wrapper -
$ ./wrapper -c "import os; print('HELLO:', os.getenv('HELLO'))"
HELLO: $WORLD"
```
We can also get useful error messages when something goes wrong
```sh
$ ./make-c-wrapper.sh /usr/bin/python3 --set HELLO WORLD --unknown-argument | gcc -x c -o wrapper - 
<stdin>:6:6: error: make-c-wrapper.sh did not understand argument --unknown-argument
    #error make-c-wrapper.sh did not understand argument --unknown-argument
     ^
1 error generated.
```
