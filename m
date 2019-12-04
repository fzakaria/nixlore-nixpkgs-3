From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluez: 5.50 -> 5.52
Date: Wed, 04 Dec 2019 19:41:15 +0000
Message-ID: <74995.rc353944308@nixpkgs.nixlore.dev>
In-Reply-To: <74995.patch.83655d69937f@nixpkgs.nixlore.dev>
References: <74995@nixpkgs.nixlore.dev> <74995.patch.83655d69937f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74995#discussion_r353944308
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15826,12 +15826,6 @@ in
> [...]
> -    enableWiimote = true;
> -    enableMidi = true;
> -    enableSixaxis = true;
> -  };
> -
>    inherit (python3Packages) bedup;
>  
>    bolt = callPackage ../os-specific/linux/bolt { };

Can you fix eval? There are still some `bluez5.overrides`:

https://github.com/NixOS/nixpkgs/blob/f13d9f2704cdd5ee49cf80f6514f5baf9eb9f2ac/pkgs/top-level/all-packages.nix#L25280-25284
