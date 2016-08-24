From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go_1_7: broken build on darwin
Date: Wed, 24 Aug 2016 17:49:25 +0000
Message-ID: <17968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17968
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
##### Building packages and commands for darwin/amd64.
runtime/internal/sys
runtime/internal/atomic
...
runtime/cgo
testing/iotest
testing/quick
cmd/internal/obj/arm
# runtime/cgo
clang-3.7: error: unknown argument: '-fdebug-prefix-map=/private/var/folders/ns/m_75wwvs38j6040135v1k9g40000gn/T/nix-build-go-1.7.drv-0/go-build556186336=/tmp/go-build'
# runtime/cgo
clang-3.7: error: unknown argument: '-fdebug-prefix-map=/private/var/folders/ns/m_75wwvs38j6040135v1k9g40000gn/T/nix-build-go-1.7.drv-0/go-build556186336=/tmp/go-build'
cmd/internal/obj/arm64
# runtime/cgo
clang-3.7: error: unknown argument: '-fdebug-prefix-map=/private/var/folders/ns/m_75wwvs38j6040135v1k9g40000gn/T/nix-build-go-1.7.drv-0/go-build556186336=/tmp/go-build'
# runtime/cgo
clang-3.7: error: unknown argument: '-fdebug-prefix-map=/private/var/folders/ns/m_75wwvs38j6040135v1k9g40000gn/T/nix-build-go-1.7.drv-0/go-build556186336=/tmp/go-build'
# runtime/cgo
clang-3.7: error: unknown argument: '-fdebug-prefix-map=/private/var/folders/ns/m_75wwvs38j6040135v1k9g40000gn/T/nix-build-go-1.7.drv-0/go-build556186336=/tmp/go-build'
# runtime/cgo
clang-3.7: error: unknown argument: '-fdebug-prefix-map=/private/var/folders/ns/m_75wwvs38j6040135v1k9g40000gn/T/nix-build-go-1.7.drv-0/go-build556186336=/tmp/go-build'
# runtime/cgo
clang-3.7: error: unknown argument: '-fdebug-prefix-map=/private/var/folders/ns/m_75wwvs38j6040135v1k9g40000gn/T/nix-build-go-1.7.drv-0/go-build556186336=/tmp/go-build'
# runtime/cgo
clang-3.7: error: unknown argument: '-fdebug-prefix-map=/private/var/folders/ns/m_75wwvs38j6040135v1k9g40000gn/T/nix-build-go-1.7.drv-0/go-build556186336=/tmp/go-build'
# runtime/cgo
clang-3.7: error: unknown argument: '-fdebug-prefix-map=/private/var/folders/ns/m_75wwvs38j6040135v1k9g40000gn/T/nix-build-go-1.7.drv-0/go-build556186336=/tmp/go-build'
# runtime/cgo
clang-3.7: error: unknown argument: '-fdebug-prefix-map=/private/var/folders/ns/m_75wwvs38j6040135v1k9g40000gn/T/nix-build-go-1.7.drv-0/go-build556186336=/tmp/go-build'
clang-3.7: error: no such file or directory: '/private/var/folders/ns/m_75wwvs38j6040135v1k9g40000gn/T/nix-build-go-1.7.drv-0/go-build556186336/runtime/cgo/_obj/_cgo_main.o'
clang-3.7: error: no such file or directory: '/private/var/folders/ns/m_75wwvs38j6040135v1k9g40000gn/T/nix-build-go-1.7.drv-0/go-build556186336/runtime/cgo/_obj/_cgo_export.o'
clang-3.7: error: no such file or directory: '/private/var/folders/ns/m_75wwvs38j6040135v1k9g40000gn/T/nix-build-go-1.7.drv-0/go-build556186336/runtime/cgo/_obj/cgo.cgo2.o'
clang-3.7: error: no such file or directory: '/private/var/folders/ns/m_75wwvs38j6040135v1k9g40000gn/T/nix-build-go-1.7.drv-0/go-build556186336/runtime/cgo/_obj/gcc_context.o'
clang-3.7: error: no such file or directory: '/private/var/folders/ns/m_75wwvs38j6040135v1k9g40000gn/T/nix-build-go-1.7.drv-0/go-build556186336/runtime/cgo/_obj/gcc_darwin_amd64.o'
clang-3.7: error: no such file or directory: '/private/var/folders/ns/m_75wwvs38j6040135v1k9g40000gn/T/nix-build-go-1.7.drv-0/go-build556186336/runtime/cgo/_obj/gcc_libinit.o'
clang-3.7: error: no such file or directory: '/private/var/folders/ns/m_75wwvs38j6040135v1k9g40000gn/T/nix-build-go-1.7.drv-0/go-build556186336/runtime/cgo/_obj/gcc_setenv.o'
clang-3.7: error: no such file or directory: '/private/var/folders/ns/m_75wwvs38j6040135v1k9g40000gn/T/nix-build-go-1.7.drv-0/go-build556186336/runtime/cgo/_obj/gcc_util.o'
clang-3.7: error: no such file or directory: '/private/var/folders/ns/m_75wwvs38j6040135v1k9g40000gn/T/nix-build-go-1.7.drv-0/go-build556186336/runtime/cgo/_obj/gcc_amd64.o'
# runtime/cgo
cannot parse $WORK/runtime/cgo/_obj/_cgo_.o as ELF, Mach-O or PE
cmd/internal/obj/mips
go/internal/gccgoimporter
go/internal/gcimporter
...
cmd/compile
builder for ‘/nix/store/9h1lfpzwgnj8r9sinw4lwx9w8s8bc2a4-go-1.7.drv’ failed with exit code 2
error: build of ‘/nix/store/9h1lfpzwgnj8r9sinw4lwx9w8s8bc2a4-go-1.7.drv’ failed
```
### Steps to reproduce

```
nix-build -iA nixpkgs.go_1_7
```
## Technical details
- System: (macOS 10.11.6)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre-git

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17968
