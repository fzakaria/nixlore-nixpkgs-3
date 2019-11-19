From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux: Adding archive.org mirror
Date: Tue, 19 Nov 2019 16:53:38 +0000
Message-ID: <73771.rc348045878@nixpkgs.nixlore.dev>
In-Reply-To: <73771.patch.ad8c1703ec5a@nixpkgs.nixlore.dev>
References: <73771@nixpkgs.nixlore.dev> <73771.patch.ad8c1703ec5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73771#discussion_r348045878
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
> @@ -59,7 +59,10 @@ let
>    src =
>      if stdenv.hostPlatform.system == "x86_64-linux" then
>        fetchurl {
> -        url = "https://repo.skype.com/deb/pool/main/s/skypeforlinux/skypeforlinux_${version}_amd64.deb";
> +        urls = [
> +          "https://repo.skype.com/deb/pool/main/s/skypeforlinux/skypeforlinux_${version}_amd64.deb"
> +          "https://web.archive.org/web/https://repo.skype.com/deb/pool/main/s/skypeforlinux/skypeforlinux_${version}_amd64.deb"
> +        ];

I have no trouble with this PR. I wonder how Archive.org feels about following the license of Skype, which I assume says you can't redistribute it :)
