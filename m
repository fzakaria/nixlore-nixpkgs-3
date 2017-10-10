From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Tue, 10 Oct 2017 22:49:49 +0000
Message-ID: <30284.rc143873588@nixpkgs.nixlore.dev>
In-Reply-To: <30284.rc143861900@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev> <30284.rc143861900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284#discussion_r143873588
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -35,25 +35,55 @@ let
> [...]
> +      set -l nix_env_setup
> +      # If we have a configuration provided by a NixOS or Nix-Darwin administrator, prefer it.
> +      if test -f /etc/nix/support/set-environment.sh
> +        set nix_env_setup /etc/nix/support/set-environment.sh
> +      else
> +        set -l common_prefix @NIX_STORE/../var/nix/profiles/default/etc/profile.d
> +        set -l script_selection nix.sh
> +a

That part is fixed now.

I'm still having `$PATH` issues, but with these checkouts together, my system works well:
- https://github.com/yurrriq/nixpkgs/commit/267033518b01b69d872139ed428f2170c3118dc0 (https://github.com/NixOS/nixpkgs/pull/30284/commits/8696c0693fd157f6e44a57f0563c16c127fc7b95 rebased on https://github.com/NixOS/nixpkgs/commit/d26f8b5e00b4a436ec8f9b7fb1b55a0dbda440c5)
- https://github.com/nix-hackers/nix-darwin/commit/0ea82db70eb47726f260466a286d6ce9eb9190ff
- https://github.com/yurrriq/dotfiles/commit/f266cfe56062469a6bf0b8bb2faa2ef9a9f5857b
