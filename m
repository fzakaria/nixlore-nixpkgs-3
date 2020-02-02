From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Added the option to enable Gitlab Container Registry
Date: Sun, 02 Feb 2020 21:12:36 +0000
Message-ID: <77639.rc373875477@nixpkgs.nixlore.dev>
In-Reply-To: <77639.patch.f2d2951a1bba@nixpkgs.nixlore.dev>
References: <77639@nixpkgs.nixlore.dev> <77639.patch.f2d2951a1bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77639#discussion_r373875477
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -381,6 +389,34 @@ in {
> [...]
> +          default = null;
> +          description = "Path to gitLab container registry certificate.";
> +        };
> +        keyFile = mkOption {
> +          type = types.path;
> +          default = null;
> +          description = "Path to gitLab container registry certificate-key.";
> +        };

see my note from above regarding duplication of configuration options.

Options not existing there but set in the gitlab module should probably be added to the dockerRegistry module.
