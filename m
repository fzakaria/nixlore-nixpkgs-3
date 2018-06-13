From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] editline: init at 1.15.3
Date: Wed, 13 Jun 2018 22:31:57 +0000
Message-ID: <41950.c397109019@nixpkgs.nixlore.dev>
In-Reply-To: <41950@nixpkgs.nixlore.dev>
References: <41950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41950#issuecomment-397109019
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me.
To improve closure size different outputs could be used, if it is supposed to be used in nix:

```
/nix/store/7yq7ffj7rsgg4x7lym7bcnja0c01p5mi-editline-1.15.3
/nix/store/7yq7ffj7rsgg4x7lym7bcnja0c01p5mi-editline-1.15.3/include
/nix/store/7yq7ffj7rsgg4x7lym7bcnja0c01p5mi-editline-1.15.3/include/editline.h
/nix/store/7yq7ffj7rsgg4x7lym7bcnja0c01p5mi-editline-1.15.3/lib
/nix/store/7yq7ffj7rsgg4x7lym7bcnja0c01p5mi-editline-1.15.3/lib/libeditline.so
/nix/store/7yq7ffj7rsgg4x7lym7bcnja0c01p5mi-editline-1.15.3/lib/libeditline.la
/nix/store/7yq7ffj7rsgg4x7lym7bcnja0c01p5mi-editline-1.15.3/lib/libeditline.so.0.0.0
/nix/store/7yq7ffj7rsgg4x7lym7bcnja0c01p5mi-editline-1.15.3/lib/libeditline.so.0
/nix/store/7yq7ffj7rsgg4x7lym7bcnja0c01p5mi-editline-1.15.3/lib/pkgconfig
/nix/store/7yq7ffj7rsgg4x7lym7bcnja0c01p5mi-editline-1.15.3/lib/pkgconfig/libeditline.pc
/nix/store/7yq7ffj7rsgg4x7lym7bcnja0c01p5mi-editline-1.15.3/lib/libeditline.a
/nix/store/7yq7ffj7rsgg4x7lym7bcnja0c01p5mi-editline-1.15.3/share
/nix/store/7yq7ffj7rsgg4x7lym7bcnja0c01p5mi-editline-1.15.3/share/doc
/nix/store/7yq7ffj7rsgg4x7lym7bcnja0c01p5mi-editline-1.15.3/share/doc/editline
/nix/store/7yq7ffj7rsgg4x7lym7bcnja0c01p5mi-editline-1.15.3/share/doc/editline/README.md
/nix/store/7yq7ffj7rsgg4x7lym7bcnja0c01p5mi-editline-1.15.3/share/doc/editline/LICENSE
/nix/store/7yq7ffj7rsgg4x7lym7bcnja0c01p5mi-editline-1.15.3/share/man
/nix/store/7yq7ffj7rsgg4x7lym7bcnja0c01p5mi-editline-1.15.3/share/man/man3
/nix/store/7yq7ffj7rsgg4x7lym7bcnja0c01p5mi-editline-1.15.3/share/man/man3/editline.3.gz
```

We do not need the static library.
