From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] spidermonkey_140: enable strictDeps, structuredAttrs, use finalAttrs.version, add pkgConfigModules and test
Date: Mon, 28 Dec 2026 15:59:29 +0000
Message-ID: <608549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608549
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228155929.I9Hlc3ldfgSFX6Uf8BjZYqkSFQTRYifrIC2gYS5XZFQ@z>

diffoscope shows only trivial (?) changes for `spidermonkey_140`:

I'm just not sure what the `+W` line means?
```
$ nix run nixpkgs#diffoscopeMinimal -- before/ after/
--- before/
+++ after/
│   --- before/bin
├── +++ after/bin
│ │   --- before/bin/js140
│ ├── +++ after/bin/js140
│ │┄ File has been modified after NT_GNU_BUILD_ID has been applied.
│ │ ├── readelf --wide --notes {}
│ │ │ @@ -1,11 +1,11 @@
│ │ │  
│ │ │  Displaying notes found in: .note.gnu.build-id
│ │ │    Owner                Data size 	Description
│ │ │ +  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)	    Build ID: ec7538290c93e6038506300fcfaa1e2ebbffe357
│ │ │ -  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)	    Build ID: c42386f7cd0c35748b0f736fe78e1dbc461e65cc
│ │ │  
│ │ │  Displaying notes found in: .note.gnu.property
│ │ │    Owner                Data size 	Description
│ │ │    GNU                  0x00000010	NT_GNU_PROPERTY_TYPE_0	      Properties: x86 ISA needed: x86-64-baseline
│ │ │  
│ │ │  Displaying notes found in: .note.ABI-tag
│ │ │    Owner                Data size 	Description
│ │ ├── strings --all --bytes=8 {}
│ │ │ @@ -1,8 +1,8 @@
│ │ │ +W/nix/store/9hqzsrdaj310ls0rp7ssx878vwpaij52-glibc-2.44-109/lib/ld-linux-x86-64.so.2
│ │ │ -/nix/store/9hqzsrdaj310ls0rp7ssx878vwpaij52-glibc-2.44-109/lib/ld-linux-x86-64.so.2
│ │ │  _ITM_deregisterTMCloneTable
│ │ │  __gmon_start__
│ │ │  _ITM_registerTMCloneTable
│ │ │  _ZN6icu_7713UnicodeStringC1EDs
│ │ │  _ZN6icu_7710UnicodeSetC1Eii
│ │ │  _ZN6icu_7710UnicodeSet16removeAllStringsEv
│ │ │  _ZNK6icu_7710UnicodeSet13getRangeCountEv
│   --- before/lib
├── +++ after/lib
│ │   --- before/lib/libmozjs-140.so
│ ├── +++ after/lib/libmozjs-140.so
│ │┄ File has been modified after NT_GNU_BUILD_ID has been applied.
│ │ ├── readelf --wide --notes {}
│ │ │ @@ -1,4 +1,4 @@
│ │ │  
│ │ │  Displaying notes found in: .note.gnu.build-id
│ │ │    Owner                Data size 	Description
│ │ │ +  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)	    Build ID: 2023221d9d36ab5bd98746dbec1a2e1f67f973a0
│ │ │ -  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)	    Build ID: 81318be2bc8a3344221faa14a62390deef5d613b

$ nix run nixpkgs#diffoscopeMinimal -- before-dev/ after-dev/
--- before-dev/
+++ after-dev/
│   --- before-dev/bin
├── +++ after-dev/bin
│ │   --- before-dev/bin/js140-config
│ ├── +++ after-dev/bin/js140-config
│ │ @@ -1,18 +1,18 @@
│ │  #!/nix/store/ds2g51mrip6633kvwslbrpynf95xcf1k-bash-5.3p20/bin/sh
│ │  # This Source Code Form is subject to the terms of the Mozilla Public
│ │  # License, v. 2.0. If a copy of the MPL was not distributed with this
│ │  # file, You can obtain one at http://mozilla.org/MPL/2.0/.
│ │  
│ │ +prefix='/nix/store/gvmndsvi2gzc7zcvs8k2cmz3453bd7h5-spidermonkey-140.17.0'
│ │ -prefix='/nix/store/6bssnbqhwfwggp6g3ag48475qfzjkkkg-spidermonkey-140.17.0'
│ │  mozilla_version='140.17.0'
│ │  JS_LIBRARY_NAME='mozjs-140'
│ │  NSPR_CFLAGS='-I/nix/store/cjs6r0zfv65b88i5dhy1c5pbyf95vjyl-nspr-4.41-dev/include'
│ │  JS_CONFIG_LIBS='-L/nix/store/rzf4hxppq3g5xlyy8bwpnxzvmqrkhlck-nspr-4.41/lib -lplds4 -lplc4 -lnspr4'
│ │ +MOZ_JS_LIBS='-L/nix/store/gvmndsvi2gzc7zcvs8k2cmz3453bd7h5-spidermonkey-140.17.0/lib -lmozjs-140'
│ │ -MOZ_JS_LIBS='-L/nix/store/6bssnbqhwfwggp6g3ag48475qfzjkkkg-spidermonkey-140.17.0/lib -lmozjs-140'
│ │  
│ │  FILENAME=`basename "$0"`
│ │  
│ │  usage()
│ │  {
│ │  	cat <<EOF
│ │  Usage: $FILENAME [OPTIONS]
│ │ @@ -78,21 +78,21 @@
│ │        ;;
│ │    esac
│ │    shift
│ │  done
│ │  
│ │  # Set variables that may be dependent upon other variables
│ │  if test -z "$exec_prefix"; then
│ │ +    exec_prefix=/nix/store/gvmndsvi2gzc7zcvs8k2cmz3453bd7h5-spidermonkey-140.17.0
│ │ -    exec_prefix=/nix/store/6bssnbqhwfwggp6g3ag48475qfzjkkkg-spidermonkey-140.17.0
│ │  fi
│ │  if test -z "$includedir"; then
│ │ +    includedir=/nix/store/cmv62fzgal502p82d5sblljg1vfdk326-spidermonkey-140.17.0-dev/include
│ │ -    includedir=/nix/store/ixibyg6r7jy1ykn69v9pwr04ip4a7lnm-spidermonkey-140.17.0-dev/include
│ │  fi
│ │  if test -z "$libdir"; then
│ │ +    libdir=/nix/store/gvmndsvi2gzc7zcvs8k2cmz3453bd7h5-spidermonkey-140.17.0/lib
│ │ -    libdir=/nix/store/6bssnbqhwfwggp6g3ag48475qfzjkkkg-spidermonkey-140.17.0/lib
│ │  fi
│ │  
│ │  if test "$echo_prefix" = "yes"; then
│ │      echo $prefix
│ │  fi
│ │  
│ │  if test "$echo_exec_prefix" = "yes"; then
│   --- before-dev/lib
├── +++ after-dev/lib
│ │   --- before-dev/lib/pkgconfig
│ ├── +++ after-dev/lib/pkgconfig
│ │ │   --- before-dev/lib/pkgconfig/mozjs-140.pc
│ │ ├── +++ after-dev/lib/pkgconfig/mozjs-140.pc
│ │ │ @@ -1,11 +1,11 @@
│ │ │ -prefix=/nix/store/6bssnbqhwfwggp6g3ag48475qfzjkkkg-spidermonkey-140.17.0
│ │ │ -exec_prefix=/nix/store/6bssnbqhwfwggp6g3ag48475qfzjkkkg-spidermonkey-140.17.0
│ │ │ -libdir=/nix/store/6bssnbqhwfwggp6g3ag48475qfzjkkkg-spidermonkey-140.17.0/lib
│ │ │ -includedir=/nix/store/ixibyg6r7jy1ykn69v9pwr04ip4a7lnm-spidermonkey-140.17.0-dev/include
│ │ │ +prefix=/nix/store/gvmndsvi2gzc7zcvs8k2cmz3453bd7h5-spidermonkey-140.17.0
│ │ │ +exec_prefix=/nix/store/gvmndsvi2gzc7zcvs8k2cmz3453bd7h5-spidermonkey-140.17.0
│ │ │ +libdir=/nix/store/gvmndsvi2gzc7zcvs8k2cmz3453bd7h5-spidermonkey-140.17.0/lib
│ │ │ +includedir=/nix/store/cmv62fzgal502p82d5sblljg1vfdk326-spidermonkey-140.17.0-dev/include
│ │ │  
│ │ │  Name: SpiderMonkey 140.17.0
│ │ │  Description: The Mozilla library for JavaScript
│ │ │  Version: 140.17.0
│ │ │  Requires.private: nspr >= 4.10
│ │ │  Libs: -L${libdir} -lmozjs-140
│ │ │  # Use -isystem for includes rather than -I, to mark them as "system headers"
│   --- before-dev/nix-support
├── +++ after-dev/nix-support
│ │   --- before-dev/nix-support/propagated-build-inputs
│ ├── +++ after-dev/nix-support/propagated-build-inputs
│ │ @@ -1 +1 @@
│ │ + /nix/store/gvmndsvi2gzc7zcvs8k2cmz3453bd7h5-spidermonkey-140.17.0
│ │ - /nix/store/6bssnbqhwfwggp6g3ag48475qfzjkkkg-spidermonkey-140.17.0
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608549
base-commit: 93a9d50c148fbea01747a9923e05c62474bf4d83
