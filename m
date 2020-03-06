From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripcord: init at 0.4.23
Date: Fri, 06 Mar 2020 20:22:02 +0000
Message-ID: <80402.rc389125172@nixpkgs.nixlore.dev>
In-Reply-To: <80402.patch.a4191571d666@nixpkgs.nixlore.dev>
References: <80402@nixpkgs.nixlore.dev> <80402.patch.a4191571d666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80402#discussion_r389125172
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ripcord/default.nix b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  src = let
> +    appimage = fetchurl {
> +      url = "https://cancel.fm/dl/Ripcord-${version}-x86_64.AppImage";
> +      sha256 = "0395w0pwr1cz8ichcbyrsscmm2p7srgjk4vkqvqgwyx41prm0x2h";
> +      name = "${pname}-${version}.AppImage";
> +    };
> +  in appimageTools.extractType2 {

```suggestion
  in appimageTools.extract {
```

looks like they are aliases of each other, and the imagetype is extracted from the image metadata:
```
  extractType1 = extract;
  extractType2 = extract;
```
```
    buildCommand = ''
      # https://github.com/AppImage/libappimage/blob/ca8d4b53bed5cbc0f3d0398e30806e0d3adeaaab/src/libappimage/utils/MagicBytesChecker.cpp#L45-L63
      eval $(r2 $src -nn -Nqc "p8j 3 @ 8" |
        jq -r '{appimageSignature: (.[:-1]|implode), appimageType: .[-1]}|
          @sh "appimageSignature=\(.appimageSignature) appimageType=\(.appimageType)"')
```
