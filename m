From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaru: init at 18.10.7
Date: Mon, 03 Dec 2018 13:40:38 +0000
Message-ID: <51153.rc238271048@nixpkgs.nixlore.dev>
In-Reply-To: <51153.patch.8dcffb4f2976@nixpkgs.nixlore.dev>
References: <51153@nixpkgs.nixlore.dev> <51153.patch.8dcffb4f2976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51153#discussion_r238271048
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22822,6 +22822,8 @@ with pkgs;
>  
>    yara = callPackage ../tools/security/yara { };
>  
> +  yaru-theme = callPackage ../misc/themes/yaru { };

That line should be relocated in the `### DATA` section.

Could we also have this derivation live under `pkgs/data/themes` (next to icons, fonts and such).
I know that ATM most other themes are under `pkgs/misc/themes` but it really is data in the end. And that top-level `misc` is too generic for anything.
