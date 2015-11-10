From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gpgstats: don't build on darwin
Date: Tue, 10 Nov 2015 16:44:23 +0000
Message-ID: <10943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10943
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building path(s) ‘/nix/store/6jrdikrnq4pfp0kcz3c2z7887lyy6rj2-gpgstats-0.5’
unpacking sources
unpacking source archive /nix/store/x9ylndxpznbnw7wacpx8pvkzwd598lpn-gpgstats-0.5.tgz
source root is gpgstats-0.5
patching sources
configuring
no configure script, doing nothing
building
make flags: SHELL=/nix/store/jxbyzscwyrrhcd2nn7hw71inbrz1zvng-bash-4.3-p42/bin/bash
clang -Wall -O2 -DVERSION=\"0.5\" -g  `gpgme-config --cflags`   -c -o error.o error.c
clang++ -Wall -O2 -DVERSION=\"0.5\" -g  `gpgme-config --cflags`   -c -o utils.o utils.cpp
utils.cpp:15:14: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
                error_exit("failed to allocate %d bytes for %s\n", size, what);
                           ^
utils.cpp:24:14: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
                error_exit("failed to reallocate to %d bytes for %s\n", newsize, what);
                           ^
utils.cpp:33:14: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
                error_exit("failed to copy string '%s': out of memory?\n", in);
                           ^
3 warnings generated.
clang++ -Wall -O2 -DVERSION=\"0.5\" -g  `gpgme-config --cflags`   -c -o array.o array.cpp
array.cpp:108:75: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        strings  = (char **   )myrealloc(strings,  sizeof(char *)   * (nin + 1), "string array");
                                                                                 ^
array.cpp:109:75: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        hashes   = (int *     )myrealloc(hashes,   sizeof(int)      * (nin + 1), "hashes array");
                                                                                 ^
array.cpp:110:87: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        counters = (long int *)myrealloc(counters, sizeof(long int) * ncounters * (nin + 1), "counter array");
                                                                                             ^
3 warnings generated.
clang++ -Wall -O2 -DVERSION=\"0.5\" -g  `gpgme-config --cflags`   -c -o iarray.o iarray.cpp
iarray.cpp:49:65: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        values  = (int *)myrealloc(values,  sizeof(int)   * (nin + 1), "values array");
                                                                       ^
iarray.cpp:50:65: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        counters = (int *)myrealloc(counters, sizeof(int) * (nin + 1), "counter array");
                                                                       ^
2 warnings generated.
clang++ -Wall -O2 -DVERSION=\"0.5\" -g  `gpgme-config --cflags`   -c -o s.o s.cpp
s.cpp:35:42: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        char *out = (char *)mymalloc(len*6 + 1, "unescape buffer");
                                                ^
s.cpp:71:34: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        char            *weekday[7+1] = { "", "Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday" };
                                          ^
s.cpp:71:38: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        char            *weekday[7+1] = { "", "Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday" };
                                              ^
s.cpp:71:48: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        char            *weekday[7+1] = { "", "Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday" };
                                                        ^
s.cpp:71:58: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        char            *weekday[7+1] = { "", "Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday" };
                                                                  ^
s.cpp:71:69: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        char            *weekday[7+1] = { "", "Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday" };
                                                                             ^
s.cpp:71:82: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        char            *weekday[7+1] = { "", "Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday" };
                                                                                          ^
s.cpp:71:94: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        char            *weekday[7+1] = { "", "Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday" };
                                                                                                      ^
s.cpp:71:104: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        char            *weekday[7+1] = { "", "Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday" };
                                                                                                                ^
s.cpp:72:34: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        char            *month[12+1]  = { "", "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec" };
                                          ^
s.cpp:72:38: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        char            *month[12+1]  = { "", "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec" };
                                              ^
s.cpp:72:45: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        char            *month[12+1]  = { "", "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec" };
                                                     ^
s.cpp:72:52: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        char            *month[12+1]  = { "", "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec" };
                                                            ^
s.cpp:72:59: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        char            *month[12+1]  = { "", "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec" };
                                                                   ^
s.cpp:72:66: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        char            *month[12+1]  = { "", "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec" };
                                                                          ^
s.cpp:72:73: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        char            *month[12+1]  = { "", "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec" };
                                                                                 ^
s.cpp:72:80: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        char            *month[12+1]  = { "", "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec" };
                                                                                        ^
s.cpp:72:87: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        char            *month[12+1]  = { "", "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec" };
                                                                                               ^
s.cpp:72:94: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        char            *month[12+1]  = { "", "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec" };
                                                                                                      ^
s.cpp:72:101: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        char            *month[12+1]  = { "", "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec" };
                                                                                                             ^
s.cpp:72:108: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        char            *month[12+1]  = { "", "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec" };
                                                                                                                    ^
s.cpp:72:115: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        char            *month[12+1]  = { "", "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec" };
                                                                                                                           ^
s.cpp:73:25: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        char            *validity[6] = { "Unknown", "Undefined", "Never", "Marginal", "Full", "Ultimate" };
                                         ^
s.cpp:73:36: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        char            *validity[6] = { "Unknown", "Undefined", "Never", "Marginal", "Full", "Ultimate" };
                                                    ^
s.cpp:73:49: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        char            *validity[6] = { "Unknown", "Undefined", "Never", "Marginal", "Full", "Ultimate" };
                                                                 ^
s.cpp:73:58: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        char            *validity[6] = { "Unknown", "Undefined", "Never", "Marginal", "Full", "Ultimate" };
                                                                          ^
s.cpp:73:70: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        char            *validity[6] = { "Unknown", "Undefined", "Never", "Marginal", "Full", "Ultimate" };
                                                                                      ^
s.cpp:73:78: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
        char            *validity[6] = { "Unknown", "Undefined", "Never", "Marginal", "Full", "Ultimate" };
                                                                                              ^
s.cpp:428:93: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
                        char *top_sigs_name = (char *)mymalloc(strlen(uids -> name) + strlen(uids -> email) + 4, "max n sigs");
                                                                                                                 ^
s.cpp:438:106: warning: conversion from string literal to 'char *' is deprecated [-Wc++11-compat-deprecated-writable-strings]
                char *top_uids_name = (char *)mymalloc(strlen(current_person_name) + strlen(current_person_email) + 4, "max n uids");
                                                                                                                       ^
s.cpp:484:113: warning: format specifies type 'int' but the argument has type 'unsigned long long' [-Wformat]
        if (dummy) printf("<TR><TD>Average subkey expiration for not already expired subkeys:</TD><TD>%d</TD></TR>\n", avg_subkey_expiration_after_now / dummy);
                                                                                                      ~~               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
                                                                                                      %llu
s.cpp:505:113: warning: format specifies type 'int' but the argument has type 'unsigned long long' [-Wformat]
        if (dummy) printf("<TR><TD>Average signature expiration for not already expired sigs:</TD><TD>%d</TD></TR>\n", avg_sigs_expiration_after_now / dummy);
                                                                                                      ~~               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
                                                                                                      %llu
s.cpp:73:9: warning: unused variable 'validity' [-Wunused-variable]
        char            *validity[6] = { "Unknown", "Undefined", "Never", "Marginal", "Full", "Ultimate" };
                         ^
33 warnings generated.
clang -Wall -W error.o utils.o array.o iarray.o s.o -lstdc++ `gpgme-config --libs` -g  -o gpgstats
ld: library not found for -lstdc++
clang-3.6: error: linker command failed with exit code 1 (use -v to see invocation)
Makefile:13: recipe for target 'gpgstats' failed
make: *** [gpgstats] Error 1
builder for ‘/nix/store/2hfh7gjmkfvfjqgfma2gzxas47lrdby6-gpgstats-0.5.drv’ failed with exit code 2
error: build of ‘/nix/store/2hfh7gjmkfvfjqgfma2gzxas47lrdby6-gpgstats-0.5.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10943
