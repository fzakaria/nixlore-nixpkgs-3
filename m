From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stlink: 1.3.0 -> 1.5.1
Date: Mon, 05 Aug 2019 18:17:26 +0000
Message-ID: <66086.rc310730311@nixpkgs.nixlore.dev>
In-Reply-To: <66086.patch.3148fd0840ab@nixpkgs.nixlore.dev>
References: <66086@nixpkgs.nixlore.dev> <66086.patch.3148fd0840ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66086#discussion_r310730311
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/stlink/default.nix b/pkgs/development/tools/misc/stlink/default.nix
> @@ -1,17 +1,19 @@
> [...]
>  # IMPORTANT: You need permissions to access the stlink usb devices. 
>  # Add services.udev.pkgs = [ pkgs.stlink ] to your configuration.nix
>  
>  let
> -  version = "1.3.0";
> +  version = "1.5.1";
>  in
>  stdenv.mkDerivation {

should be able to get rid the `let ... in ..` as well
```suggestion
stdenv.mkDerivation rec {
```
