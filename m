From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_In_`lib/trivial/makeExtensible*`_allow_extender?= =?utf-8?q?s_to_refer_to_refixer_=E2=80=A6?=
Date: Wed, 14 Dec 2016 09:36:14 +0000
Message-ID: <20927.c266987390@nixpkgs.nixlore.dev>
In-Reply-To: <20927@nixpkgs.nixlore.dev>
References: <20927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20927#issuecomment-266987390
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp if I understand correctly `packageOverrides` can only be used in your `~/.nixpkgs/config.nix`. I need to override the package set on a per-project base, e.g. to add additional Python packages that other packages use as well. Most of the time just overriding the Python package set is sufficient, but I think it should be possible to override the top-level set as well.

I've added the following example to the Nixpkgs manual
```
let
  pkgs = import <nixpkgs> {};
  newpkgs = pkgs.overridePackages ( pkgsself: pkgssuper: {
    python27 = let
      packageOverrides = self: super: {
        numpy = super.numpy_1_10;
      };
    in pkgssuper.python27.override {inherit packageOverrides;};
  } );
in newpkgs.inkscape
```
