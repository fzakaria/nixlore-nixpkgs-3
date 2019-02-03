From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: remove `res.` (next stage super)
Date: Sun, 03 Feb 2019 12:41:47 +0000
Message-ID: <55061.c460048240@nixpkgs.nixlore.dev>
In-Reply-To: <55061@nixpkgs.nixlore.dev>
References: <55061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55061#issuecomment-460048240
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be caused by an interaction with overlays. In nixos/modules/config/no-x-libs.nix:

```
    nixpkgs.overlays = singleton (const (super: {
      pinentry = super.pinentry_ncurses;
    }));
```
