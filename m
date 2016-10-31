From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gringo fails to build in master
Date: Mon, 31 Oct 2016 10:21:30 +0000
Message-ID: <19950.c257258827@nixpkgs.nixlore.dev>
In-Reply-To: <19950@nixpkgs.nixlore.dev>
References: <19950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19950#issuecomment-257258827
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested the patch just now and it doesn't fix the problem.
``` diff
diff -r gringo-4.5.4-source/libgringo/src/term.cc gringo-4.5.4-source-patched/libgringo/src/term.cc
562c562,563
<     return FWString(prefix + std::to_string((*auxNum)++));
---
>     unsigned long x = (*auxNum)++;
>     return FWString(prefix + std::to_string(x));
```
```
scons: Reading SConscript files ...
Checking for bison 2.5... yes
Checking for re2c... yes
Checking whether the C++ compiler works... yes
Checking whether the (shared) C++ compiler works... yes
Auto-detecting python (python-config)... no
Auto-detecting python (pkg-config)... no
Auto-detecting lua (pkg-config)... no
Checking for C++ function snprintf()... no
Checking for C++ function __builtin_snprintf()... no
Checking for C++ function vsnprintf()... no
Checking for C++ function __builtin_vsnprintf()... no
Checking for C++ function std::to_string()... no
Auto-detecting tbb (pkg-config)... no
Auto-detecting cppunit (pkg-config)... no
scons: done reading SConscript files.
scons: Building targets ...
g++ -o build/debug/app/gringo/main.o -c -std=c++11 -O0 -g -Wall -W -pedantic -DMISSING_STD_TO_STRING=1 -I/nix/store/jlds9bqhgyag03rzk3sipj7g3qi930gd-python-2.7.12/include/python2.7 -Ilibgringo -Ibuild/debug/libgringo/src -Ilibgringo/src -Ilibprogram_opts -Ilibprogram_opts/src app/gringo/main.cc
In file included from libprogram_opts/program_opts/application.h:31:0,
                 from app/gringo/main.cc:40:
libprogram_opts/program_opts/program_options.h:123:22: warning: 'template<class> class std::auto_ptr' is deprecated [-Wdeprecated-declarations]
  void addOption(std::auto_ptr<Option> option);
                      ^
In file included from /nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/memory:81:0,
                 from libgringo/gringo/utility.hh:24,
                 from libgringo/gringo/flyweight.hh:33,
                 from libgringo/gringo/input/programbuilder.hh:24,
                 from libgringo/gringo/input/nongroundparser.hh:24,
                 from app/gringo/main.cc:27:
/nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/bits/unique_ptr.h:49:28: note: declared here
   template<typename> class auto_ptr;
                            ^
In file included from app/gringo/main.cc:41:0:
libprogram_opts/program_opts/typed_value.h: In member function 'bool ProgramOptions::NotifiedValue<T>::doParse(const string&, const string&)':
libprogram_opts/program_opts/typed_value.h:118:8: warning: 'template<class> class std::auto_ptr' is deprecated [-Wdeprecated-declarations]
   std::auto_ptr<T> holder;
        ^
In file included from /nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/memory:81:0,
                 from libgringo/gringo/utility.hh:24,
                 from libgringo/gringo/flyweight.hh:33,
                 from libgringo/gringo/input/programbuilder.hh:24,
                 from libgringo/gringo/input/nongroundparser.hh:24,
                 from app/gringo/main.cc:27:
/nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/bits/unique_ptr.h:49:28: note: declared here
   template<typename> class auto_ptr;
                            ^
g++ -o build/debug/libgringo/src/python.o -c -std=c++11 -O0 -g -Wall -W -pedantic -DMISSING_STD_TO_STRING=1 -I/nix/store/jlds9bqhgyag03rzk3sipj7g3qi930gd-python-2.7.12/include/python2.7 -Ilibgringo -Ibuild/debug/libgringo/src -Ilibgringo/src -Ilibprogram_opts -Ilibprogram_opts/src libgringo/src/python.cc
g++ -o build/debug/libgringo/src/lua.o -c -std=c++11 -O0 -g -Wall -W -pedantic -DMISSING_STD_TO_STRING=1 -I/nix/store/jlds9bqhgyag03rzk3sipj7g3qi930gd-python-2.7.12/include/python2.7 -Ilibgringo -Ibuild/debug/libgringo/src -Ilibgringo/src -Ilibprogram_opts -Ilibprogram_opts/src libgringo/src/lua.cc
g++ -o build/debug/libgringo/src/terms.o -c -std=c++11 -O0 -g -Wall -W -pedantic -DMISSING_STD_TO_STRING=1 -I/nix/store/jlds9bqhgyag03rzk3sipj7g3qi930gd-python-2.7.12/include/python2.7 -Ilibgringo -Ibuild/debug/libgringo/src -Ilibgringo/src -Ilibprogram_opts -Ilibprogram_opts/src libgringo/src/terms.cc
g++ -o build/debug/libgringo/src/scripts.o -c -std=c++11 -O0 -g -Wall -W -pedantic -DMISSING_STD_TO_STRING=1 -I/nix/store/jlds9bqhgyag03rzk3sipj7g3qi930gd-python-2.7.12/include/python2.7 -Ilibgringo -Ibuild/debug/libgringo/src -Ilibgringo/src -Ilibprogram_opts -Ilibprogram_opts/src libgringo/src/scripts.cc
g++ -o build/debug/libgringo/src/term.o -c -std=c++11 -O0 -g -Wall -W -pedantic -DMISSING_STD_TO_STRING=1 -I/nix/store/jlds9bqhgyag03rzk3sipj7g3qi930gd-python-2.7.12/include/python2.7 -Ilibgringo -Ibuild/debug/libgringo/src -Ilibgringo/src -Ilibprogram_opts -Ilibprogram_opts/src libgringo/src/term.cc
libgringo/src/term.cc: In member function 'Gringo::FWString Gringo::AuxGen::uniqueName(const char*)':
libgringo/src/term.cc:563:46: error: call of overloaded 'to_string(long unsigned int&)' is ambiguous
     return FWString(prefix + std::to_string(x));
                                              ^
In file included from libgringo/gringo/term.hh:24:0,
                 from libgringo/src/term.cc:21:
libgringo/gringo/bug.hh:41:15: note: candidate: std::__cxx11::string std::to_string(int)
 inline string to_string(int x) {
               ^
libgringo/gringo/bug.hh:47:15: note: candidate: std::__cxx11::string std::to_string(unsigned int)
 inline string to_string(unsigned x) {
               ^
libgringo/gringo/bug.hh:53:15: note: candidate: std::__cxx11::string std::to_string(long int)
 inline string to_string(long x) {
               ^
libgringo/gringo/bug.hh:59:15: note: candidate: std::__cxx11::string std::to_string(long unsigned int)
 inline string to_string(unsigned long x) {
               ^
libgringo/gringo/bug.hh:65:15: note: candidate: std::__cxx11::string std::to_string(long long int)
 inline string to_string(long long x) {
               ^
libgringo/gringo/bug.hh:71:15: note: candidate: std::__cxx11::string std::to_string(long long unsigned int)
 inline string to_string(unsigned long long x) {
               ^
In file included from /nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/string:52:0,
                 from /nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.h:40,
                 from /nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/bits/ios_base.h:41,
                 from /nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/ios:42,
                 from /nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/ostream:38,
                 from /nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/iterator:64,
                 from libgringo/gringo/bug.hh:24,
                 from libgringo/gringo/term.hh:24,
                 from libgringo/src/term.cc:21:
/nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/bits/basic_string.h:5351:3: note: candidate: std::__cxx11::string std::__cxx11::to_string(long double)
   to_string(long double __val)
   ^
/nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/bits/basic_string.h:5342:3: note: candidate: std::__cxx11::string std::__cxx11::to_string(double)
   to_string(double __val)
   ^
/nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/bits/basic_string.h:5333:3: note: candidate: std::__cxx11::string std::__cxx11::to_string(float)
   to_string(float __val)
   ^
/nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/bits/basic_string.h:5327:3: note: candidate: std::__cxx11::string std::__cxx11::to_string(long long unsigned int)
   to_string(unsigned long long __val)
   ^
/nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/bits/basic_string.h:5321:3: note: candidate: std::__cxx11::string std::__cxx11::to_string(long long int)
   to_string(long long __val)
   ^
/nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/bits/basic_string.h:5315:3: note: candidate: std::__cxx11::string std::__cxx11::to_string(long unsigned int)
   to_string(unsigned long __val)
   ^
/nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/bits/basic_string.h:5310:3: note: candidate: std::__cxx11::string std::__cxx11::to_string(long int)
   to_string(long __val)
   ^
/nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/bits/basic_string.h:5304:3: note: candidate: std::__cxx11::string std::__cxx11::to_string(unsigned int)
   to_string(unsigned __val)
   ^
/nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/bits/basic_string.h:5299:3: note: candidate: std::__cxx11::string std::__cxx11::to_string(int)
   to_string(int __val)
   ^
libgringo/src/term.cc: In member function 'virtual Gringo::UTerm Gringo::VarTerm::renameVars(Gringo::Term::RenameMap&) const':
libgringo/src/term.cc:963:91: error: call of overloaded 'to_string(std::unordered_map<Gringo::Flyweight<std::__cxx11::basic_string<char> >, std::pair<Gringo::Flyweight<std::__cxx11::basic_string<char> >, std::shared_ptr<Gringo::Value> > >::size_type)' is ambiguous
         ret.first->second.first  = (bindRef ? "X" : "Y") + std::to_string(names.size() - 1); 
                                                                                           ^
In file included from libgringo/gringo/term.hh:24:0,
                 from libgringo/src/term.cc:21:
libgringo/gringo/bug.hh:41:15: note: candidate: std::__cxx11::string std::to_string(int)
 inline string to_string(int x) {
               ^
libgringo/gringo/bug.hh:47:15: note: candidate: std::__cxx11::string std::to_string(unsigned int)
 inline string to_string(unsigned x) {
               ^
libgringo/gringo/bug.hh:53:15: note: candidate: std::__cxx11::string std::to_string(long int)
 inline string to_string(long x) {
               ^
libgringo/gringo/bug.hh:59:15: note: candidate: std::__cxx11::string std::to_string(long unsigned int)
 inline string to_string(unsigned long x) {
               ^
libgringo/gringo/bug.hh:65:15: note: candidate: std::__cxx11::string std::to_string(long long int)
 inline string to_string(long long x) {
               ^
libgringo/gringo/bug.hh:71:15: note: candidate: std::__cxx11::string std::to_string(long long unsigned int)
 inline string to_string(unsigned long long x) {
               ^
In file included from /nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/string:52:0,
                 from /nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/bits/locale_classes.h:40,
                 from /nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/bits/ios_base.h:41,
                 from /nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/ios:42,
                 from /nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/ostream:38,
                 from /nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/iterator:64,
                 from libgringo/gringo/bug.hh:24,
                 from libgringo/gringo/term.hh:24,
                 from libgringo/src/term.cc:21:
/nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/bits/basic_string.h:5351:3: note: candidate: std::__cxx11::string std::__cxx11::to_string(long double)
   to_string(long double __val)
   ^
/nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/bits/basic_string.h:5342:3: note: candidate: std::__cxx11::string std::__cxx11::to_string(double)
   to_string(double __val)
   ^
/nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/bits/basic_string.h:5333:3: note: candidate: std::__cxx11::string std::__cxx11::to_string(float)
   to_string(float __val)
   ^
/nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/bits/basic_string.h:5327:3: note: candidate: std::__cxx11::string std::__cxx11::to_string(long long unsigned int)
   to_string(unsigned long long __val)
   ^
/nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/bits/basic_string.h:5321:3: note: candidate: std::__cxx11::string std::__cxx11::to_string(long long int)
   to_string(long long __val)
   ^
/nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/bits/basic_string.h:5315:3: note: candidate: std::__cxx11::string std::__cxx11::to_string(long unsigned int)
   to_string(unsigned long __val)
   ^
/nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/bits/basic_string.h:5310:3: note: candidate: std::__cxx11::string std::__cxx11::to_string(long int)
   to_string(long __val)
   ^
/nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/bits/basic_string.h:5304:3: note: candidate: std::__cxx11::string std::__cxx11::to_string(unsigned int)
   to_string(unsigned __val)
   ^
/nix/store/psmdlfqys1031hhyjhky4qphgyscmgdg-gcc-5.4.0/include/c++/5.4.0/bits/basic_string.h:5299:3: note: candidate: std::__cxx11::string std::__cxx11::to_string(int)
   to_string(int __val)
   ^
libgringo/src/term.cc: In member function 'virtual double Gringo::FunctionTerm::estimate(double, const VarSet&) const':
libgringo/src/term.cc:1849:37: error: 'pow' is not a member of 'std'
         double root = std::max(1.0, std::pow(((*name).empty() ? size : size/2.0), 1.0/args.size()));
                                     ^
scons: *** [build/debug/libgringo/src/term.o] Error 1
scons: building terminated because of errors.
```
There seems to be an additional error:
```
libgringo/src/term.cc:1849:37: error: 'pow' is not a member of 'std'
         double root = std::max(1.0, std::pow(((*name).empty() ? size : size/2.0), 1.0/args.size()));
                                     ^
```
