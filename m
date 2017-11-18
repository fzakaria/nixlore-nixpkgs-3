From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcef: init at 51.0.2704.47-1414
Date: Sat, 18 Nov 2017 06:08:41 +0000
Message-ID: <15648.c345421391@nixpkgs.nixlore.dev>
In-Reply-To: <15648@nixpkgs.nixlore.dev>
References: <15648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15648#issuecomment-345421391
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar I am trying to package the new minecraft launcher (work in progress branch: https://github.com/ryantm/nixpkgs/tree/minecraft )  and `ldd result/share/minecraft/launcher` says it needs libcef.so, so I would like to see it in nixpkgs. I tried cherry picking this commit and depending on libcef, and an assertion failed:

```
ryantm@laptop2 ~/p/nixpkgs (minecraft)$ nix-build -A pkgs.minecraft --show-trace
error: while evaluating the attribute ‘installPhase’ of the derivation ‘minecraft-2.0.579’ at /home/ryantm/p/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating ‘makeSearchPathOutput’ at /home/ryantm/p/nixpkgs/lib/strings.nix:94:42, called from /home/ryantm/p/nixpkgs/pkgs/games/minecraft/default.nix:58:22:
while evaluating ‘makeSearchPath’ at /home/ryantm/p/nixpkgs/lib/strings.nix:84:28, called from /home/ryantm/p/nixpkgs/lib/strings.nix:94:48:
while evaluating anonymous function at /home/ryantm/p/nixpkgs/lib/strings.nix:85:32, called from undefined position:
while evaluating the attribute ‘version’ of the derivation ‘cef-63.0.3239.40’ at /home/ryantm/p/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:98:11:
assertion failed at /home/ryantm/p/nixpkgs/pkgs/development/libraries/libcef/default.nix:19:13
```
