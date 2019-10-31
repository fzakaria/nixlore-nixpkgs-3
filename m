From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package libabigail
Date: Thu, 31 Oct 2019 09:00:07 +0000
Message-ID: <72341.c548273598@nixpkgs.nixlore.dev>
In-Reply-To: <72341@nixpkgs.nixlore.dev>
References: <72341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72341#issuecomment-548273598
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created the initial packaging here: https://github.com/prusnak/nixpkgs/commit/5b4cc24fd865571891cbe3572f4181300db0e67a

The configuration is here:

```
    Prefix                                         : /nix/store/zalymvcg1s62hizva6918b5m5jjp3ajq-libabigail-1.6
    Source code location                           : .
    C Compiler                                     : gcc
    C++ Compiler                                   : g++
    GCC visibility attribute supported             : yes
    Python                                         : no

 OPTIONAL FEATURES:
    Enable zip archives                            : no
    Use a C++-11 compiler                          : no
    libdw has the dwarf_getalt function            : yes
    Enable rpm support in abipkgdiff               : no
    Enable deb support in abipkgdiff               : no
    Enable GNU tar archive support in abipkgdiff   : yes
    Enable bash completion                         : no
    Enable fedabipkgdiff                           : no
    Enable python 3                                : no
    Enable running tests under Valgrind            : no
    Generate html apidoc                           : no
    Generate html manual                           : no
```

but still the build ends up with:

```
g++: error: /usr/lib/rpm/redhat/redhat-hardened-ld: No such file or directory
```

Please advise:
* which disabled features do you want to have enabled (by adding required dependences)?
* have you seen the missing `redhat-hardened-ld` earlier?
