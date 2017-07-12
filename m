From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add cmakeFlags for auto-type and yubikey
Date: Wed, 12 Jul 2017 10:18:40 +0000
Message-ID: <27321.rc126916996@nixpkgs.nixlore.dev>
In-Reply-To: <27321.patch.9dd2c39eb83a@nixpkgs.nixlore.dev>
References: <27321@nixpkgs.nixlore.dev> <27321.patch.9dd2c39eb83a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27321#discussion_r126916996
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
> @@ -16,7 +16,11 @@ stdenv.mkDerivation rec {
>      sha256 = "0gg75mjy2p7lyh8nnivmyn7bjp1zyx26zm8s1fak7d2di2r0mnjc";
>    };
>  
> -  cmakeFlags = [ "-DWITH_GUI_TESTS=ON" ] ++ (optional withKeePassHTTP "-DWITH_XC_HTTP=ON");
> +  cmakeFlags = [ 
> +    "-DWITH_GUI_TESTS=ON" 
> +    "-DWITH_XC_AUTOTYPE=ON"
> +    "-DWITH_XC_YUBIKEY=ON"

This requires more dependencies as described here: https://github.com/keepassxreboot/keepassxc/wiki/Building-KeePassXC#build-dependencies
