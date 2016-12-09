From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: 1.1.11 -> 1.1.15, add security patch.
Date: Fri, 09 Dec 2016 18:59:28 +0000
Message-ID: <21023.c266093228@nixpkgs.nixlore.dev>
In-Reply-To: <21023@nixpkgs.nixlore.dev>
References: <21023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21023#issuecomment-266093228
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I tried checking the bootstrap tools on Linux, but with or without this change I'm unable to evaluate 'test' attribute:

```
$ nix-build pkgs/top-level/release.nix -A stdenvBootstrapTools.x86_64-linux.test -Q --show-trace
error: while evaluating the attribute ‘buildCommand’ of the derivation ‘test-bootstrap-tools’ at /home/will/misc/2016/dec/nixpkgs-musl/pkgs/stdenv/linux/make-bootstrap-tools.nix:188:5:
while evaluating anonymous function at /home/will/misc/2016/dec/nixpkgs-musl/pkgs/stdenv/linux/default.nix:6:1, called from /home/will/misc/2016/dec/nixpkgs-musl/pkgs/stdenv/linux/make-bootstrap-tools.nix:176:21:
assertion failed at /home/will/misc/2016/dec/nixpkgs-musl/pkgs/stdenv/linux/make-bootstrap-tools.nix:183:19
```

Quick investigation suggests this is due to 5c6234a7d3f0b430d7dc941dc1ab059c42729611, although maybe I'm invoking things wrong under the new system.

Anyway, looks like 'dist' seems to work for both x86_64-linux and i686-linux, with the contained 'busybox' binary seemingly working fine.
