From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: fix cross make-fonts-cache & make-fonts-config
Date: Sat, 08 Dec 2018 17:54:23 +0000
Message-ID: <51601.c445477402@nixpkgs.nixlore.dev>
In-Reply-To: <51601@nixpkgs.nixlore.dev>
References: <51601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51601#issuecomment-445477402
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ttuegel does the `fontconfig` binary needs to be passed from the module at all?
> Would it not be enough, if we set a version in the `default.nix` function?

I don't understand what you mean, but

> A better fix could be passing the right argument in nixos/modules/config/fonts/fontconfig-penultimate.nix and nixos/modules/config/fonts/fontconfig.nix.

Passing in `fontconfig = buildPackages.fontconfig` from the NixOS module sounds like a solution to me.
