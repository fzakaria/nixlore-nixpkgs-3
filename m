From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/installer/cd-dvd/iso-image: Move config out of bash code
Date: Wed, 16 Dec 2026 19:13:14 +0000
Message-ID: <567389.rc4951683823@nixpkgs.nixlore.dev>
In-Reply-To: <567389.patch.a0afab7a12cc@nixpkgs.nixlore.dev>
References: <567389@nixpkgs.nixlore.dev> <567389.patch.a0afab7a12cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567389#discussion_r4951683823
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216191314.fo6B9TE2--yscQHp4QzHIyf1gOrLd8bBBgCiA75YF-0@z>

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

In this particular case, I’m of two minds. On one hand, you want to move away from Bash; on the other, you’re adding more shell commands. How does that fit together?
