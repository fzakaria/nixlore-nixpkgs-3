From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: add comment to default-package-overrides in configuration-hackage2nix.yaml
Date: Mon, 06 Jan 2020 00:40:31 +0000
Message-ID: <76912.c570965974@nixpkgs.nixlore.dev>
In-Reply-To: <76912@nixpkgs.nixlore.dev>
References: <76912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76912#issuecomment-570965974
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Thanks for cleaning this up and merging it in.

I saw your additional commit in https://github.com/NixOS/nixpkgs/pull/76982/commits/3ab6627c92a45e273041a8e56d21c41ac4c55504, and your message about this here: https://github.com/NixOS/nixpkgs/pull/76883#issuecomment-570907334.

I'm wondering if you had any policies in mind for when we allow/disallow things to be added `default-package-overrides`?

For instance, https://github.com/NixOS/nixpkgs/pull/76883 is a problem because it appears that a newer version of `gi-gdkx11` causes `taffybar` to fail to build.  I think `taffybar` is used by a non-trivial number of users, so ideally we should try to keep it working.  (The same way we try to keep things like `cabal-install`, `stack`, `xmonad`, etc working.)

https://github.com/NixOS/nixpkgs/pull/76883 could be solved by adding `gi-gdkx11` to `default-package-overrides`.  Or, it could be solved by adding `gi-gdkx11` to `extra-packages`, getting `hackage2nix` to generate `gi-gdkx11_3_0_9`, and overriding all the derivations that need it (like `taffybar`).

Do you have a preference for how to handle these types of problems?
