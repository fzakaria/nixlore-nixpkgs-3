From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminus-font: enable characters variants switching
Date: Mon, 20 Jun 2022 08:01:56 +0000
Message-ID: <63724.c1160106931@nixpkgs.nixlore.dev>
In-Reply-To: <63724@nixpkgs.nixlore.dev>
References: <63724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63724#issuecomment-1160106931
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the override in the [comment above](https://github.com/NixOS/nixpkgs/pull/63724#issuecomment-706126143) is subtly incorrect — it replaces the value of `patches` completely, but the current version of the `terminus_font` package actually has a patch inside, and that patch gets removed by the override.

The correct override should use `(old.patches or [])` to make sure that any Nixpkgs-provided patches are still applied:
```nix
self: super:
{
  terminus_font = super.terminus_font.overrideAttrs (old: {
      patches = (old.patches or []) ++ [
        "alt/ll2.diff"
	"alt/td1.diff"
      ];
    });
}
```
