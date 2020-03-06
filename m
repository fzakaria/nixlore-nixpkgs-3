From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripcord: init at 0.4.23
Date: Fri, 06 Mar 2020 20:20:11 +0000
Message-ID: <80402.rc389124316@nixpkgs.nixlore.dev>
In-Reply-To: <80402.rc389100342@nixpkgs.nixlore.dev>
References: <80402@nixpkgs.nixlore.dev> <80402.rc389100342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80402#discussion_r389124316
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ripcord/default.nix b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  src = let
> +    appimage = fetchurl {
> +      url = "https://cancel.fm/dl/Ripcord-${version}-x86_64.AppImage";
> +      sha256 = "0395w0pwr1cz8ichcbyrsscmm2p7srgjk4vkqvqgwyx41prm0x2h";
> +      name = "${pname}-${version}.AppImage";
> +    };
> +  in appimageTools.extractType2 {
> +    inherit name;

ah, I apologize, 
```suggestion
    name = "${pname}-${version}";
```
