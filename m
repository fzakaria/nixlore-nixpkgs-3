From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] modules sks-keyserver and pgpkeyserver-lite web frontend
Date: Mon, 31 Jul 2017 07:57:54 +0000
Message-ID: <27515.rc130291262@nixpkgs.nixlore.dev>
In-Reply-To: <27515.patch.0d5eeb935b2b@nixpkgs.nixlore.dev>
References: <27515@nixpkgs.nixlore.dev> <27515.patch.0d5eeb935b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27515#discussion_r130291262
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/sks.nix b/nixos/modules/services/security/sks.nix
> @@ -0,0 +1,84 @@
> [...]
> +        type = types.package;
> +        description = "
> +          Which sks derivation to use.
> +        ";
> +      };
> +
> +      hkpAddress = mkOption {
> +        default = [ "127.0.0.1" "::" ];

Did you mean `::1` here? Or is this the upstream default?
