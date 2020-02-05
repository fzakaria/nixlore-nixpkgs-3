From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefoxPackages.*: remove unsupported packages, clean up derivation
Date: Wed, 05 Feb 2020 14:06:17 +0000
Message-ID: <79115.rc375273700@nixpkgs.nixlore.dev>
In-Reply-To: <79115.rc373876277@nixpkgs.nixlore.dev>
References: <79115@nixpkgs.nixlore.dev> <79115.rc373876277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79115#discussion_r375273700
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
> @@ -40,64 +40,6 @@ rec {
> [...]
> -    updateScript = callPackage ./update.nix {
> -      attrPath = "firefox-esr-60-unwrapped";
> -      versionSuffix = "esr";
> -      versionKey = "ffversion";
> -    };
> -  };
> -
>    firefox-esr-68 = common rec {

There are times where there are two overlapping ESRs (for a few months). I'd prefer if we give people the option to slowly transition between them once a new ESR has been released. I would just keep it the way we've been doing it (for now).
