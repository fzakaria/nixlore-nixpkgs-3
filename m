From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild should use nix.* options when building nixpkgs
Date: Sat, 06 Aug 2016 09:03:02 +0000
Message-ID: <8160.c238013857@nixpkgs.nixlore.dev>
In-Reply-To: <8160@nixpkgs.nixlore.dev>
References: <8160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8160#issuecomment-238013857
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For 1, the config should be set by `nix.*` options in nixos config, which IMHO significantly lowers the possibility of making a mistake. Some real checking would be better, of course.

That work-around would have to be more complicated. IIRC our nix (daemon) reads config from `/etc/nix/` directly, and you clearly don't want `nixos-rebuild` change that at that point.
