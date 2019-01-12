From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: problems with colorful emoji fonts
Date: Sat, 12 Jan 2019 20:08:42 +0000
Message-ID: <53139.c453777304@nixpkgs.nixlore.dev>
In-Reply-To: <53139@nixpkgs.nixlore.dev>
References: <53139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53139#issuecomment-453777304
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Surprisingly (at least to me) it does. No idea what this "internal" means then :slightly_smiling_face:

I believe `internal` just means that the option will not show on the website/manual. I did not find any other mention than this:

https://github.com/NixOS/nixpkgs/blob/ad23ea312d37b8086ea62bd6be33c2c07e5a9963/nixos/doc/manual/default.nix#L8-L9

----

Looking at the fontconfig module, it indeed seems that `fonts.fontconfig.confPackages` is the only way to insert font configuration:

https://github.com/NixOS/nixpkgs/blob/ad23ea312d37b8086ea62bd6be33c2c07e5a9963/nixos/modules/config/fonts/fontconfig.nix#L450
https://github.com/NixOS/nixpkgs/blob/ad23ea312d37b8086ea62bd6be33c2c07e5a9963/nixos/modules/config/fonts/fontconfig.nix#L254-L260

----

Hmm, `fontconfig-ultimate` (Infinality) package no longer builds, maybe we should remove the module.

---

Perhaps it would be possible to diff the `/etc/fonts/conf.d` directories on Arch and NixOS?
