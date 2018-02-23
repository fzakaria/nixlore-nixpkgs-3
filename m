From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] softether module: fix dataDir option
Date: Fri, 23 Feb 2018 12:35:11 +0000
Message-ID: <35343.rc170240685@nixpkgs.nixlore.dev>
In-Reply-To: <35343.rc170239328@nixpkgs.nixlore.dev>
References: <35343@nixpkgs.nixlore.dev> <35343.rc170239328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35343#discussion_r170240685
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/softether/4.18.nix b/pkgs/servers/softether/4.18.nix
> @@ -48,6 +48,6 @@ stdenv.mkDerivation rec {
>      homepage = https://www.softether.org/;
>      license = licenses.gpl2;
>      maintainers = [ maintainers.rick68 ];
> -    platforms = platforms.linux;
> +    platforms = filter (p: p != "aarch64-linux") platforms.linux;

@Mic92 Thanks, aarch64 is disabled now, as I have no aarch64 machines to test. Also they don't support it officially yet: https://www.softether.org/4-docs/1-manual/5._SoftEther_VPN_Bridge_Manual/5.1_Operating_System_Requirements#5.1.2._Support_for_Linux
