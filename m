From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opera: 60.0.3255.170 -> 62.0.3331.43
Date: Mon, 08 Jul 2019 22:58:24 +0000
Message-ID: <64439.rc301333936@nixpkgs.nixlore.dev>
In-Reply-To: <64439.patch.87bc26169b19@nixpkgs.nixlore.dev>
References: <64439@nixpkgs.nixlore.dev> <64439.patch.87bc26169b19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64439#discussion_r301333936
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/opera/default.nix b/pkgs/applications/networking/browsers/opera/default.nix
> @@ -118,10 +121,10 @@ in stdenv.mkDerivation {
> [...]
> -  meta = {
> -    homepage = https://www.opera.com;
> +  meta = with lib; {
> +    homepage = "https://www.opera.com";
>      description = "Web browser";
> -    platforms = [ "x86_64-linux" ];
> -    license = stdenv.lib.licenses.unfree;
> +    platforms = platforms.linux;

Please revert the change here. The binary is only for that platform.
