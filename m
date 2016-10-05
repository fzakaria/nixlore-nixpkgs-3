From: "Meyermagic" <Meyermagic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tomahawk Segmentation Fault on start
Date: Wed, 05 Oct 2016 00:25:44 +0000
Message-ID: <19238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19238
X-GitHub-Login: Meyermagic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Possibly related to #17598, Tomahawk crashes before the GUI initializes with a segmentation fault.
### Steps to reproduce
```
$ tomahawk
Translation: Tomahawk: Using system locale: "en_US" 
Translation: Qt: Using default locale, system locale one not found: "en_US" 
TomahawkApp thread: QThread(0x1e05950) 
17:14:25 [0]: Starting Tomahawk... 
17:14:25 [1]: Default font: -1 9 "Roboto" 14 
17:14:25 [0]: void TomahawkUtils::setHeadless(bool) headless is false 
17:14:25 [1]: Setting NAM: QNetworkAccessManager(0x20d6860) 
17:14:25 [1]: Init AudioEngine 
17:14:26 [1]: void AudioEngine::setVolume(int) 75 
17:14:26 [1]: Tomahawk::Pipeline::Pipeline(QObject*) Using 12 threads 
17:14:26 [1]: Init Database. 
17:14:26 [5]: Using database: "/home/meyer/.local/share/Tomahawk/tomahawk.db" 
17:14:26 [0]: Database schema of "/home/meyer/.local/share/Tomahawk/tomahawk.db" "QSQLITE" is 31 
17:14:26 [0]: Database ID: "3e160caf-25e8-438b-84ba-d7102fc6d624" 
17:14:26 [1]: Opening Lucene directory: "/home/meyer/.local/share/Tomahawk/tomahawk.lucene" 
Segmentation fault

$ cat $(which tomahawk)
#! /nix/store/d20f169ryps7ds2qak0r5n1f4hhxr80h-bash-4.3-p42/bin/bash -e
export QT_PLUGIN_PATH=/nix/store/j5vijy4kv9iw0z3s229l58src1a4nk92-phonon-backend-vlc-0.8.1/lib/kde4/plugins${QT_PLUGIN_PATH:+:}$QT_PLUGIN_PATH
exec -a "$0" /nix/store/msgchqlri3hamzhb98d7jznhc9sl94gp-tomahawk-0.8.4/bin/.tomahawk-wrapped "${extraFlagsArray[@]}" "$@"

$ gdb /nix/store/msgchqlri3hamzhb98d7jznhc9sl94gp-tomahawk-0.8.4/bin/.tomahawk-wrapped
GNU gdb (GDB) 7.11
Copyright (C) 2016 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.  Type "show copying"
and "show warranty" for details.
This GDB was configured as "x86_64-pc-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<http://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
<http://www.gnu.org/software/gdb/documentation/>.
For help, type "help".
Type "apropos word" to search for com(run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
mands related to "word"...
Reading symbols from /nix/store/msgchqlri3hamzhb98d7jznhc9sl94gp-tomahawk-0.8.4/bin/.tomahawk-wrapped...(no debugging symbols found)...done.
(gdb) run
Starting program: /nix/store/msgchqlri3hamzhb98d7jznhc9sl94gp-tomahawk-0.8.4/bin/.tomahawk-wrapped 
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/phffgv3pwihmpdyk8xsz3wv8ydysch8w-glibc-2.23/lib/libthread_db.so.1".
warning: File "/nix/store/kxac9yv62zff2pj6k1j4d6hiz8jdi2f3-gcc-5.3.0-lib/lib/libstdc++.so.6.0.21-gdb.py" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load".
To enable execution of this file add
    add-auto-load-safe-path /nix/store/kxac9yv62zff2pj6k1j4d6hiz8jdi2f3-gcc-5.3.0-lib/lib/libstdc++.so.6.0.21-gdb.py
line to your configuration file "/home/meyer/.gdbinit".
To completely disable this security protection add
    set auto-load safe-path /
line to your configuration file "/home/meyer/.gdbinit".
For more information about this security protection see the
"Auto-loading safe path" section in the GDB manual.  E.g., run from the shell:
    info "(gdb)Auto-loading safe path"
Translation: Tomahawk: Using system locale: "en_US" 
Translation: Qt: Using default locale, system locale one not found: "en_US" 
TomahawkApp thread: QThread(0xce4950) 
17:15:48 [0]: Starting Tomahawk... 
17:15:48 [1]: Default font: -1 9 "Roboto" 14 
17:15:48 [0]: void TomahawkUtils::setHeadless(bool) headless is false 
17:15:48 [1]: Setting NAM: QNetworkAccessManager(0xf1b3d0) 
17:15:48 [1]: Init AudioEngine 
17:15:48 [1]: void AudioEngine::setVolume(int) 75 
17:15:48 [1]: Tomahawk::Pipeline::Pipeline(QObject*) Using 12 threads 
17:15:48 [1]: Init Database. 
17:15:48 [5]: Using database: "/home/meyer/.local/share/Tomahawk/tomahawk.db" 
17:15:48 [0]: Database schema of "/home/meyer/.local/share/Tomahawk/tomahawk.db" "QSQLITE" is 31 
17:15:48 [0]: Database ID: "3e160caf-25e8-438b-84ba-d7102fc6d624" 
17:15:48 [1]: Opening Lucene directory: "/home/meyer/.local/share/Tomahawk/tomahawk.lucene" 

Program received signal SIGSEGV, Segmentation fault.
0x00007ffff262f2ed in boost::filesystem::detail::status(boost::filesystem::path const&, boost::system::error_code*) ()
   from /nix/store/6ipnrbwx772y4gl16cja2l9v2z3a67cw-boost-1.60.0-lib/lib/libboost_filesystem.so.1.60.0
(gdb) bt full
#0  0x00007ffff262f2ed in boost::filesystem::detail::status(boost::filesystem::path const&, boost::system::error_code*) ()
   from /nix/store/6ipnrbwx772y4gl16cja2l9v2z3a67cw-boost-1.60.0-lib/lib/libboost_filesystem.so.1.60.0
No symbol table info available.
#1  0x00007ffff1e1e142 in Lucene::FileUtils::fileExists(std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> > const&) () from /nix/store/6azxyb9hy1w2fm5p2i16d6p6ri572ymd-lucene++-3.0.6/lib/liblucene++.so.0
No symbol table info available.
#2  0x00007ffff1df05a0 in Lucene::FSDirectory::FSDirectory(std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocat(run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
or<wchar_t> > const&, boost::shared_ptr<Lucene::LockFactory> const&) ()
   from /nix/store/6azxyb9hy1w2fm5p2i16d6p6ri572ymd-lucene++-3.0.6/lib/liblucene++.so.0
No symbol table info available.
#3  0x00007ffff1dcce09 in Lucene::SimpleFSDirectory::SimpleFSDirectory(std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> > const&, boost::shared_ptr<Lucene::LockFactory> const&) ()
   from /nix/store/6azxyb9hy1w2fm5p2i16d6p6ri572ymd-lucene++-3.0.6/lib/liblucene++.so.0
No symbol table info available.
#4  0x00007ffff1def982 in Lucene::FSDirectory::open(std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> > const&, boost::shared_ptr<Lucene::LockFactory> const&) () from /nix/store/6azxyb9hy1w2fm5p2i16d6p6ri572ymd-lucene++-3.0.6/lib/liblucene++.so.0
No symbol table info available.
#5  0x00007ffff1defbb4 in Lucene::FSDirectory::open(std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> > const&) () from /nix/store/6azxyb9hy1w2fm5p2i16d6p6ri572ymd-lucene++-3.0.6/lib/liblucene++.so.0
No symbol table info available.
#6  0x00007ffff6d0296b in FuzzyIndex::FuzzyIndex(QObject*, QString const&, bool) ()
   from /nix/store/msgchqlri3hamzhb98d7jznhc9sl94gp-tomahawk-0.8.4/lib/libtomahawk.so.0.8.4
No symbol table info available.
#7  0x00007ffff6d06683 in Tomahawk::DatabaseFuzzyIndex::DatabaseFuzzyIndex(QObject*, bool) ()
   from /nix/store/msgchqlri3hamzhb98d7jznhc9sl94gp-tomahawk-0.8.4/lib/libtomahawk.so.0.8.4
No symbol table info available.
#8  0x00007ffff6d15a6a in Tomahawk::DatabaseImpl::DatabaseImpl(QString const&) ()
   from /nix/store/msgchqlri3hamzhb98d7jznhc9sl94gp-tomahawk-0.8.4/lib/libtomahawk.so.0.8.4
No symbol table info available.
#9  0x00007ffff6cfaa86 in Tomahawk::Database::Database(QString const&, QObject*) ()
   from /nix/store/msgchqlri3hamzhb98d7jznhc9sl94gp-tomahawk-0.8.4/lib/libtomahawk.so.0.8.4
No symbol table info available.
#10 0x000000000043be4b in TomahawkApp::initDatabase() ()
No symbol table info available.
#11 0x000000000043fa77 in TomahawkApp::init() ()
No symbol table info available.
#12 0x000000000042f939 in main ()
No symbol table info available.

$ valgrind /nix/store/msgchqlri3hamzhb98d7jznhc9sl94gp-tomahawk-0.8.4/bin/.tomahawk-wrapped
==3342== Memcheck, a memory error detector
==3342== Copyright (C) 2002-2015, and GNU GPL'd, by Julian Seward et al.
==3342== Using Valgrind-3.11.0 and LibVEX; rerun with -h for copyright info
==3342== Command: /nix/store/msgchqlri3hamzhb98d7jznhc9sl94gp-tomahawk-0.8.4/bin/.tomahawk-wrapped
==3342== 
Translation: Tomahawk: Using system locale: "en_US" 
Translation: Qt: Using default locale, system locale one not found: "en_US" 
TomahawkApp thread: QThread(0x18fb76f0) 
17:23:51 [0]: Starting Tomahawk... 
17:23:52 [1]: Default font: -1 9 "Roboto" 14 
17:23:52 [0]: void TomahawkUtils::setHeadless(bool) headless is false 
17:23:52 [1]: Setting NAM: QNetworkAccessManager(0x215a4f80) 
17:23:52 [1]: Init AudioEngine 
17:23:53 [1]: void AudioEngine::setVolume(int) 75 
17:23:53 [1]: Tomahawk::Pipeline::Pipeline(QObject*) Using 12 threads 
17:23:53 [1]: Init Database. 
17:23:53 [5]: Using database: "/home/meyer/.local/share/Tomahawk/tomahawk.db" 
17:23:53 [0]: Database schema of "/home/meyer/.local/share/Tomahawk/tomahawk.db" "QSQLITE" is 31 
17:23:53 [0]: Database ID: "3e160caf-25e8-438b-84ba-d7102fc6d624" 
17:23:53 [1]: Opening Lucene directory: "/home/meyer/.local/share/Tomahawk/tomahawk.lucene" 
==3342== Invalid read of size 8
==3342==    at 0xA3DB2ED: boost::filesystem::detail::status(boost::filesystem::path const&, boost::system::error_code*) (in /nix/store/6ipnrbwx772y4gl16cja2l9v2z3a67cw-boost-1.60.0-lib/lib/libboost_filesystem.so.1.60.0)
==3342==    by 0xB187141: Lucene::FileUtils::fileExists(std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> > const&) (in /nix/store/6azxyb9hy1w2fm5p2i16d6p6ri572ymd-lucene++-3.0.6/lib/liblucene++.so.3.0.6)
==3342==    by 0xB15959F: Lucene::FSDirectory::FSDirectory(std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> > const&, boost::shared_ptr<Lucene::LockFactory> const&) (in /nix/store/6azxyb9hy1w2fm5p2i16d6p6ri572ymd-lucene++-3.0.6/lib/liblucene++.so.3.0.6)
==3342==    by 0xB135E08: Lucene::SimpleFSDirectory::SimpleFSDirectory(std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> > const&, boost::shared_ptr<Lucene::LockFactory> const&) (in /nix/store/6azxyb9hy1w2fm5p2i16d6p6ri572ymd-lucene++-3.0.6/lib/liblucene++.so.3.0.6)
==3342==    by 0xB158981: Lucene::FSDirectory::open(std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> > const&, boost::shared_ptr<Lucene::LockFactory> const&) (in /nix/store/6azxyb9hy1w2fm5p2i16d6p6ri572ymd-lucene++-3.0.6/lib/liblucene++.so.3.0.6)
==3342==    by 0xB158BB3: Lucene::FSDirectory::open(std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> > const&) (in /nix/store/6azxyb9hy1w2fm5p2i16d6p6ri572ymd-lucene++-3.0.6/lib/liblucene++.so.3.0.6)
==3342==    by 0x5AB296A: FuzzyIndex::FuzzyIndex(QObject*, QString const&, bool) (in /nix/store/msgchqlri3hamzhb98d7jznhc9sl94gp-tomahawk-0.8.4/lib/libtomahawk.so.0.8.4)
==3342==    by 0x5AB6682: Tomahawk::DatabaseFuzzyIndex::DatabaseFuzzyIndex(QObject*, bool) (in /nix/store/msgchqlri3hamzhb98d7jznhc9sl94gp-tomahawk-0.8.4/lib/libtomahawk.so.0.8.4)
==3342==    by 0x5AC5A69: Tomahawk::DatabaseImpl::DatabaseImpl(QString const&) (in /nix/store/msgchqlri3hamzhb98d7jznhc9sl94gp-tomahawk-0.8.4/lib/libtomahawk.so.0.8.4)
==3342==    by 0x5AAAA85: Tomahawk::Database::Database(QString const&, QObject*) (in /nix/store/msgchqlri3hamzhb98d7jznhc9sl94gp-tomahawk-0.8.4/lib/libtomahawk.so.0.8.4)
==3342==    by 0x43BE4A: TomahawkApp::initDatabase() (in /nix/store/msgchqlri3hamzhb98d7jznhc9sl94gp-tomahawk-0.8.4/bin/.tomahawk-wrapped)
==3342==    by 0x43FA76: TomahawkApp::init() (in /nix/store/msgchqlri3hamzhb98d7jznhc9sl94gp-tomahawk-0.8.4/bin/.tomahawk-wrapped)
==3342==  Address 0x0 is not stack'd, malloc'd or (recently) free'd
==3342== 
==3342== 
==3342== Process terminating with default action of signal 11 (SIGSEGV)
==3342==  Access not within mapped region at address 0x0
==3342==    at 0xA3DB2ED: boost::filesystem::detail::status(boost::filesystem::path const&, boost::system::error_code*) (in /nix/store/6ipnrbwx772y4gl16cja2l9v2z3a67cw-boost-1.60.0-lib/lib/libboost_filesystem.so.1.60.0)
==3342==    by 0xB187141: Lucene::FileUtils::fileExists(std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> > const&) (in /nix/store/6azxyb9hy1w2fm5p2i16d6p6ri572ymd-lucene++-3.0.6/lib/liblucene++.so.3.0.6)
==3342==    by 0xB15959F: Lucene::FSDirectory::FSDirectory(std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> > const&, boost::shared_ptr<Lucene::LockFactory> const&) (in /nix/store/6azxyb9hy1w2fm5p2i16d6p6ri572ymd-lucene++-3.0.6/lib/liblucene++.so.3.0.6)
==3342==    by 0xB135E08: Lucene::SimpleFSDirectory::SimpleFSDirectory(std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> > const&, boost::shared_ptr<Lucene::LockFactory> const&) (in /nix/store/6azxyb9hy1w2fm5p2i16d6p6ri572ymd-lucene++-3.0.6/lib/liblucene++.so.3.0.6)
==3342==    by 0xB158981: Lucene::FSDirectory::open(std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> > const&, boost::shared_ptr<Lucene::LockFactory> const&) (in /nix/store/6azxyb9hy1w2fm5p2i16d6p6ri572ymd-lucene++-3.0.6/lib/liblucene++.so.3.0.6)
==3342==    by 0xB158BB3: Lucene::FSDirectory::open(std::__cxx11::basic_string<wchar_t, std::char_traits<wchar_t>, std::allocator<wchar_t> > const&) (in /nix/store/6azxyb9hy1w2fm5p2i16d6p6ri572ymd-lucene++-3.0.6/lib/liblucene++.so.3.0.6)
==3342==    by 0x5AB296A: FuzzyIndex::FuzzyIndex(QObject*, QString const&, bool) (in /nix/store/msgchqlri3hamzhb98d7jznhc9sl94gp-tomahawk-0.8.4/lib/libtomahawk.so.0.8.4)
==3342==    by 0x5AB6682: Tomahawk::DatabaseFuzzyIndex::DatabaseFuzzyIndex(QObject*, bool) (in /nix/store/msgchqlri3hamzhb98d7jznhc9sl94gp-tomahawk-0.8.4/lib/libtomahawk.so.0.8.4)
==3342==    by 0x5AC5A69: Tomahawk::DatabaseImpl::DatabaseImpl(QString const&) (in /nix/store/msgchqlri3hamzhb98d7jznhc9sl94gp-tomahawk-0.8.4/lib/libtomahawk.so.0.8.4)
==3342==    by 0x5AAAA85: Tomahawk::Database::Database(QString const&, QObject*) (in /nix/store/msgchqlri3hamzhb98d7jznhc9sl94gp-tomahawk-0.8.4/lib/libtomahawk.so.0.8.4)
==3342==    by 0x43BE4A: TomahawkApp::initDatabase() (in /nix/store/msgchqlri3hamzhb98d7jznhc9sl94gp-tomahawk-0.8.4/bin/.tomahawk-wrapped)
==3342==    by 0x43FA76: TomahawkApp::init() (in /nix/store/msgchqlri3hamzhb98d7jznhc9sl94gp-tomahawk-0.8.4/bin/.tomahawk-wrapped)
==3342==  If you believe this happened as a result of a stack
==3342==  overflow in your program's main thread (unlikely but
==3342==  possible), you can try to increase the size of the
==3342==  main thread stack using the --main-stacksize= flag.
==3342==  The main thread stack size used in this run was 8388608.
==3342== 
==3342== HEAP SUMMARY:
==3342==     in use at exit: 3,210,565 bytes in 35,117 blocks
==3342==   total heap usage: 86,840 allocs, 51,723 frees, 21,041,259 bytes allocated
==3342== 
==3342== LEAK SUMMARY:
==3342==    definitely lost: 6,784 bytes in 82 blocks
==3342==    indirectly lost: 13,414 bytes in 553 blocks
==3342==      possibly lost: 126,612 bytes in 1,013 blocks
==3342==    still reachable: 3,063,755 bytes in 33,469 blocks
==3342==                       of which reachable via heuristic:
==3342==                         length64           : 547,136 bytes in 468 blocks
==3342==                         newarray           : 5,800 bytes in 17 blocks
==3342==         suppressed: 0 bytes in 0 blocks
==3342== Rerun with --leak-check=full to see details of leaked memory
==3342== 
==3342== For counts of detected and suppressed errors, rerun with: -v
==3342== ERROR SUMMARY: 1 errors from 1 contexts (suppressed: 1 from 1)
Segmentation fault
```
## Technical details
- System: 17.03pre93018.98a750b (Gorilla)
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: 17.03pre93018.98a750b

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19238
