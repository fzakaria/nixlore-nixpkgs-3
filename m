From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_In_`lib/trivial/makeExtensible*`_allow_extender?= =?utf-8?q?s_to_refer_to_refixer_=E2=80=A6?=
Date: Thu, 15 Dec 2016 23:26:23 +0000
Message-ID: <20927.c267474647@nixpkgs.nixlore.dev>
In-Reply-To: <20927@nixpkgs.nixlore.dev>
References: <20927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20927#issuecomment-267474647
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if I understand correctly `packageOverrides` can only be used in your `~/.nixpkgs/config.nix`.

True, but you can provide a custom one as argument of `import <nixpkgs>`:
```nix
let
  newpkgs = import <nixpkgs> {
    config = {
      packageOverrides = pkgs: { ... };
    };
  };
in
  newpkgs.inkscape
```
This example will also exclude the per-user configuration, as the `packageOverrides` used to do.
