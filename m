From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Tue, 20 Nov 2018 11:59:11 +0000
Message-ID: <50835.c440248652@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-440248652
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildGoPackage` is fixed now:

```
$ nix build -f . pkgsCross.aarch64-multiplatform.elvish
$ file result-bin/bin/elvish
result-bin/bin/elvish: ELF 64-bit LSB executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /nix/store/0c1clf8rl63b3l4sqqr1mpp29902m57c-glibc-2.27-aarch64-unknown-linux-gnu/lib/ld-linux-aarch64.so.1, for GNU/Linux 2.6.32, Go BuildID=s2HUFx1YRJLBf56cDmHU/4QRuig_jqP6FcviBxenT/NasHTJsI-jidztc70wLy/qUhGf8GKE7Aju14I2mlR, not stripped
```
