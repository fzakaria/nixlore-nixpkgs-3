From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: Generalize theming
Date: Mon, 13 May 2019 13:48:48 +0000
Message-ID: <61328.c491829743@nixpkgs.nixlore.dev>
In-Reply-To: <61328@nixpkgs.nixlore.dev>
References: <61328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61328#issuecomment-491829743
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh well, it's not terribly important. It'd just be an optimization.

Anyway, if you're interested in how to do it:

In general, creating a fixed-output drv amounts to declaring the output checksum, as in
```nix
let # for syntax highlighting
outputHashMode = "recursive"; # or "flat"
outputHashAlgo = "sha256";
outputHash = "....";
```
Since the drv in this case is supposed to produce an output containing a single file from a single file source, it'd be neater if you could flatten the whole thing into a single expr. I expect you could do that with `fetchurl` + `postFetch`.  See https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchurl/default.nix for the specifics.

In general, to make it local-only, you'd add attrs
```nix
let # for syntax highlighting
preferLocalBuild = true;
allowSubstitutes = false;
```
(This would be unnecessary with `fetchurl`).
