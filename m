From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Fixup various setuid/setgid permission problems, part 2
Date: Wed, 28 Jun 2017 21:28:48 +0000
Message-ID: <26939.rc124661613@nixpkgs.nixlore.dev>
In-Reply-To: <26939.patch.707145a955ad@nixpkgs.nixlore.dev>
References: <26939@nixpkgs.nixlore.dev> <26939.patch.707145a955ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26939#discussion_r124661613
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firejail/default.nix b/pkgs/os-specific/linux/firejail/default.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation {
>    '';
>  
>    preBuild = ''
> -    sed -e "s@/etc/@$out/etc/@g" -i Makefile
> +    sed -e "s@/etc/@$out/etc/@g" -e "/chmod u+s/d" -i Makefile

I don't like differential rights management, so perhaps you could replace that.
