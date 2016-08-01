From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rustcBeta: Fix build
Date: Mon, 01 Aug 2016 10:41:57 +0000
Message-ID: <17316.c236547815@nixpkgs.nixlore.dev>
In-Reply-To: <17316@nixpkgs.nixlore.dev>
References: <17316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17316#issuecomment-236547815
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on `rustBeta.rustc`:

```
make[1]: *** No rule to make target 'clang_rt.builtins_x86_64_osx'.  Stop.
make[1]: Leaving directory '/private/var/folders/d4/0bw6hrcd1s5962bw7k_k7mjc0000gn/T/nix-build-rustc-beta-1.11.0-g9333c42.drv-0/rust-9333c42/x86_64-apple-darwin/rt/compiler-rt'
make: *** [/private/var/folders/d4/0bw6hrcd1s5962bw7k_k7mjc0000gn/T/nix-build-rustc-beta-1.11.0-g9333c42.drv-0/rust-9333c42/mk/rt.mk:469: x86_64-apple-darwin/rt/libcompiler-rt.a] Error 2
builder for ‘/nix/store/lrayrdvb6nr43spwpf45i115dia5lcy5-rustc-beta-1.11.0-g9333c42.drv’ failed with exit code 2
error: build of ‘/nix/store/lrayrdvb6nr43spwpf45i115dia5lcy5-rustc-beta-1.11.0-g9333c42.drv’ failed
```
