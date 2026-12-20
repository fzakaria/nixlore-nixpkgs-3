From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add `boot.initrd.credentials`
Date: Sun, 20 Dec 2026 16:28:05 +0000
Message-ID: <603760.rc4993907140@nixpkgs.nixlore.dev>
In-Reply-To: <603760.patch.984ffd72f685@nixpkgs.nixlore.dev>
References: <603760@nixpkgs.nixlore.dev> <603760.patch.984ffd72f685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603760#discussion_r4993907140
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220162805.WJA336G2FvwMAWtp-CvqLBMbd7cAVfhbZlwIBkqNa6k@z>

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

Perhaps, `types.nullOr (types.enum [ ... ])` with the types that are feasible in the initramfs? systemd-creds can theoretically take types that are feasible only in stage 2 and depends on the host.
