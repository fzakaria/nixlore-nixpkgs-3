From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: 5.50 -> 5.51
Date: Wed, 30 Oct 2019 16:02:05 +0000
Message-ID: <69460.rc340709846@nixpkgs.nixlore.dev>
In-Reply-To: <69460.rc340694000@nixpkgs.nixlore.dev>
References: <69460@nixpkgs.nixlore.dev> <69460.rc340694000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69460#discussion_r340709846
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15619,9 +15619,13 @@ in
> [...]
> -    enableWiimote = true;
> +    enableHealth = true;
> +    enableMesh = true;
>      enableMidi = true;
> +    enableNfc = true;
> +    enableSap = true;
>      enableSixaxis = true;
> +    enableWiimote = true;

there are two different packages. `bluez` and `bluezFull`. I'm not sure why there were two in the first place, but for one of them the arguments need to be passed. :/
