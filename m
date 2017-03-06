From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kiwix: refactor and fix expression
Date: Mon, 06 Mar 2017 14:59:05 +0000
Message-ID: <23525.rc104432335@nixpkgs.nixlore.dev>
In-Reply-To: <23525.patch.869878255429@nixpkgs.nixlore.dev>
References: <23525@nixpkgs.nixlore.dev> <23525.patch.869878255429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23525#discussion_r104432335
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kiwix/default.nix b/pkgs/applications/misc/kiwix/default.nix
> @@ -28,6 +28,7 @@ let
>                then { tar = xulrunner64_tar; sdk = xulrunnersdk64_tar; }
>                else { tar = xulrunner32_tar; sdk = xulrunnersdk32_tar; };
>  
> +  ctpp2 = callPackage ../../../development/libraries/ctpp2 { inherit stdenv; };

Sorry I do not understand the purpose of using `callPackage` here. How is stdenv in this context different?
