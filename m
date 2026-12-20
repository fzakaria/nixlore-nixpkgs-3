From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonsai-disk-usage: init at 2.2.1-unstable-2026-10-09
Date: Sun, 20 Dec 2026 12:54:55 +0000
Message-ID: <590588.c7887070442@nixpkgs.nixlore.dev>
In-Reply-To: <590588@nixpkgs.nixlore.dev>
References: <590588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590588#issuecomment-7887070442
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220125455.Ntm_ChmwFXmMaSJXKg0qu7BZg4ViVHbtzxoLr51nAM0@z>

I run `nix run 'nixpkgs#nixpkgs-review' pr 590588` and `bonsai-tui` fails to build.

```
[...several lines omitted...]
-- Configuring done (0.5s)
-- Generating done (0.0s)
CMake Warning (unused-cli):
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_BINDIR
    CMAKE_INSTALL_DOCDIR
    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_INFODIR
    CMAKE_INSTALL_LIBDIR
    CMAKE_INSTALL_LIBEXECDIR
    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_SBINDIR


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j24 SHELL=/nix/store/0pyz2yqh3dicxn8sgiqgbvp052rxm42h-bash-5.3p20/bin/bash
[  9%] Embedding default config into /build/source/build/gen/defaults.hpp
/nix/store/0pyz2yqh3dicxn8sgiqgbvp052rxm42h-bash-5.3p20/bin/bash: line 1: xxd: command not found
make[2]: *** [CMakeFiles/generate_bonsai_conf_header.dir/build.make:76: gen/defaults.hpp] Error 127
make[2]: *** Deleting file 'gen/defaults.hpp'
make[1]: *** [CMakeFiles/Makefile2:93: CMakeFiles/generate_bonsai_conf_header.dir/all] Error 2
make: *** [Makefile:139: all] Error 2
```
