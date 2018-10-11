From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] buildbot: Python 3 support and other improvements
Date: Thu, 11 Oct 2018 21:32:50 +0000
Message-ID: <45890.rc224611197@nixpkgs.nixlore.dev>
In-Reply-To: <45890.patch.73c523a605d4@nixpkgs.nixlore.dev>
References: <45890@nixpkgs.nixlore.dev> <45890.patch.73c523a605d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45890#discussion_r224611197
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildbot/master.nix b/nixos/modules/services/continuous-integration/buildbot/master.nix
> @@ -175,18 +199,25 @@ in {
> [...]
>          description = "Packages to add to PATH for the buildbot process.";
>        };
> +
> +      pythonPackages = mkOption {
> +        default = pythonPackages: with pythonPackages; [ ];
> +        defaultText = "pythonPackages: with pythonPackages [ ]";
> +        description = "Packages to add the to the PYTHONPATH of the buildbot process.";
> +        example = literalExample "pythonPackages: with pythonPackages [ requests ]";

Missing `;` after `pythonPackages`

Also in `defaultText`.
