From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/installer/cd-dvd/iso-image: Move config out of bash code
Date: Wed, 16 Dec 2026 19:54:02 +0000
Message-ID: <567389.rc4952255176@nixpkgs.nixlore.dev>
In-Reply-To: <567389.rc4951683823@nixpkgs.nixlore.dev>
References: <567389@nixpkgs.nixlore.dev> <567389.rc4951683823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567389#discussion_r4952255176
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -262,110 +265,200 @@ let
> [...]
> +      # This message will only be viewable on the default (UEFI) console.
> +      echo ""
> +      echo "Loading graphical boot menu..."
> +      echo ""
> +      echo "Press 't' to use the text boot menu on this console..."
> +      echo ""
> +
> +    ''

What Bash commands am I adding? You left this command on the closing `''` of a multiline Nix string that contains GRUB commands…
