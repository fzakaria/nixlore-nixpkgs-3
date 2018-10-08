From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limesuite: 18.06.0->18.10.0
Date: Mon, 08 Oct 2018 19:50:39 +0000
Message-ID: <48067.rc223478595@nixpkgs.nixlore.dev>
In-Reply-To: <48067.rc223477246@nixpkgs.nixlore.dev>
References: <48067@nixpkgs.nixlore.dev> <48067.rc223477246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48067#discussion_r223478595
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/limesuite/default.nix b/pkgs/applications/misc/limesuite/default.nix
> @@ -36,10 +38,6 @@ in stdenv.mkDerivation {
>  
>      mkdir -p $out/share/limesuite
>      cp bin/Release/lms7suite_mcu/* $out/share/limesuite
> -
> -    cp bin/dualRXTX $out/bin
> -    cp bin/basicRX $out/bin
> -    cp bin/singleRX $out/bin

Those are compiled from example code. The binaries are not useful by themselves (I did not realize that in the first version). For example `basicRX` just sets the receiver to 800MHz and discards the received samples.
