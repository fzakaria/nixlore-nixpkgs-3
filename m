From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Tue, 14 Feb 2017 10:52:26 +0000
Message-ID: <16654.rc101007292@nixpkgs.nixlore.dev>
In-Reply-To: <16654.patch.69794e333a41@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev> <16654.patch.69794e333a41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#discussion_r101007292
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -0,0 +1,224 @@
> [...]
> +        the Ambient set so that the real program cannot modify its own
> +        capabilities!! This may be too restrictive for cases in which
> +        the real program needs cap_setpcap but it at least leans on
> +        the side security paranoid vs. too relaxed.
> +      '';
> +    };
> +
> +    security.old-wrapperDir = lib.mkOption {

Please don't use dashes in option names.

But TBH, this option really has no reason to exist. There is no use case for changing these paths.
