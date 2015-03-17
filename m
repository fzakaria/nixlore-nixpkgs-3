From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add packages for a number of fonts.
Date: Tue, 17 Mar 2015 20:50:24 +0000
Message-ID: <6793.c82594845@nixpkgs.nixlore.dev>
In-Reply-To: <6793@nixpkgs.nixlore.dev>
References: <6793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6793#issuecomment-82594845
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The `fonts` attribute: up to now we were putting almost everything directly into the top level, including all fonts AFAIK. I would either have _all_ fonts under the attribute or none. Also, I think we would need `recurseIntoAttrs` for the fonts to be usable by nix-env.
- Installable `fonts.conf` files: this use case hasn't occurred to me. /cc @ttuegel, @lethalman. At first blush, I think we should add this to the default font config (to cover both nix-env and systemPackages):

  ```
  <include ignore_missing="yes">~/.nix-profile/etc/fonts/conf.d</include>
  <include ignore_missing="yes">/run/current-system/sw/etc/fonts/conf.d</include>
  ```
  Which reminds me that there's special `fonts.fonts` not covered by either... I don't know right now what's best.
