From: "thilobillerbeck" <thilobillerbeck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Added the option to enable Gitlab Container Registry
Date: Sun, 09 Feb 2020 23:11:20 +0000
Message-ID: <77639.rc376824905@nixpkgs.nixlore.dev>
In-Reply-To: <77639.rc373875477@nixpkgs.nixlore.dev>
References: <77639@nixpkgs.nixlore.dev> <77639.rc373875477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77639#discussion_r376824905
X-GitHub-Login: thilobillerbeck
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

These are the options, which control the endpoint, which is presented to the user. I think this should stay there.
