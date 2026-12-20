From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add `boot.initrd.credentials`
Date: Sun, 20 Dec 2026 18:56:01 +0000
Message-ID: <603760.rc4994495750@nixpkgs.nixlore.dev>
In-Reply-To: <603760.rc4993907140@nixpkgs.nixlore.dev>
References: <603760@nixpkgs.nixlore.dev> <603760.rc4993907140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603760#discussion_r4994495750
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -196,6 +270,75 @@ in
> [...]
> +              ./secret-dropbear-key;
> +          }
> +        '';
> +      };
> +
> +      key = mkOption {
> +        default = null;
> +        type = types.nullOr types.str;

Done, afaik it's only `null`, `auto-initrd`, and `tpm2` for now.
