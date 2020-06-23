From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sourcehut: include module
Date: Tue, 23 Jun 2020 10:55:03 +0000
Message-ID: <65109.rc444137043@nixpkgs.nixlore.dev>
In-Reply-To: <65109.patch.b015be302070@nixpkgs.nixlore.dev>
References: <65109@nixpkgs.nixlore.dev> <65109.patch.b015be302070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65109#discussion_r444137043
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
> @@ -0,0 +1,168 @@
> [...]
> +      default = "/var/sourcehut";
> +      description = ''
> +        Root state path for the sourcehut network.
> +      '';
> +    };
> +
> +    settings = mkOption {
> +      type = with types; attrsOf (attrsOf (nullOr (either bool (either int (either float (either str path))))));

This will produce a crazy type like the one in #86402. Can you add a decription with `// { description = "..."; }`?
