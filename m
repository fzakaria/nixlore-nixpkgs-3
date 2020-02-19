From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-option: add `--nesting-limit` option to avoid infinite recursions
Date: Wed, 19 Feb 2020 12:13:26 +0000
Message-ID: <79360.c588193729@nixpkgs.nixlore.dev>
In-Reply-To: <79360@nixpkgs.nixlore.dev>
References: <79360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79360#issuecomment-588193729
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> in the NixOS manual is true and understated -- I found no way to take a NixOS system that defines nixpkgs.pkgs across the 19.03 → 19.09 upgrade because of the gnome3.corePackages → services.gnome3.core-shell.enable rename combined with references to these package names in NixOS modules.

You're absolutely right - that's AFAIK a known issue (and one of the main reasons why I'm using `nixos-rebuild -I` now).

Anyway, thanks a lot for the feedback, I agree that this change only makes sense if you have low recursion limits. Unless you're faster, I'll take a closer look at your suggestions next weekend and file another PR :)
