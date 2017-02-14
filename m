From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Tue, 14 Feb 2017 14:49:49 +0000
Message-ID: <16654.rc101050860@nixpkgs.nixlore.dev>
In-Reply-To: <16654.patch.69794e333a41@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev> <16654.patch.69794e333a41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#discussion_r101050860
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -0,0 +1,215 @@
> [...]
> +          capabilities = "cap_net_raw+ep";
> +        };
> +      };
> +      description = ''
> +        This option allows the ownership and permissions on the setuid
> +        wrappers for specific programs to be overridden from the
> +        default (setuid root, but not setgid root).
> +

One more nitpick: empty lines in descriptions don't turn into paragraph breaks in the manual, you have to use `<para>` explicitly.
