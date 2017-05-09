From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go compiler is built using clang, but buildGoPackage function then uses gcc, which can clash
Date: Tue, 09 May 2017 11:52:43 +0000
Message-ID: <25626.c300140442@nixpkgs.nixlore.dev>
In-Reply-To: <25626@nixpkgs.nixlore.dev>
References: <25626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25626#issuecomment-300140442
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you successfully compile this file: https://raw.githubusercontent.com/golang/go/master/misc/cgo/errors/issue14669.go ?

```
# command-line-arguments
cgo-dwarf-inference:2:8: error: enumerator value for '__cgo_enum__0' is not an integer constant
cgo-dwarf-inference:5:8: error: enumerator value for '__cgo_enum__2' is not an integer constant
cgo-dwarf-inference:8:2: error: initializer element is not constant
cgo-dwarf-inference:8:2: note: (near initialization for '__cgodebug_data[0]')
cgo-dwarf-inference:10:2: error: initializer element is not constant
cgo-dwarf-inference:10:2: note: (near initialization for '__cgodebug_data[2]')
```

Further check,
```
ldd `which go`
	linux-vdso.so.1 (0x00007fffb1770000)
	libpthread.so.0 => /nix/store/63gvnrj4z154kpyjpskl6s0hwmyx9x0w-glibc-2.25/lib/libpthread.so.0 (0x00007f236c314000)
	libc.so.6 => /nix/store/63gvnrj4z154kpyjpskl6s0hwmyx9x0w-glibc-2.25/lib/libc.so.6 (0x00007f236bf75000)
	/nix/store/63gvnrj4z154kpyjpskl6s0hwmyx9x0w-glibc-2.25/lib/ld-linux-x86-64.so.2 (0x00007f236c532000)
```
proves that go is compiled with gcc by default on NixOS.

Running `nix-shell -p go clang` wouldn't do since I have `go` installed deterministically from configuration.nix. I had also uncommented `go` from configuration.nix and rerun `nix-shell -p go clang`, to no avail.

note: here is an alternative path for gcc for now (that you had figured out the clang one but I can't reproduce), I have `geth` running just fine after a `make` from the source dir.
