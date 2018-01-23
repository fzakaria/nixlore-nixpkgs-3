From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] misc cross fixes, batch 4
Date: Tue, 23 Jan 2018 23:31:43 +0000
Message-ID: <34198.rc163410900@nixpkgs.nixlore.dev>
In-Reply-To: <34198.patch.10aa7a9611b4@nixpkgs.nixlore.dev>
References: <34198@nixpkgs.nixlore.dev> <34198.patch.10aa7a9611b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34198#discussion_r163410900
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/jwhois/default.nix b/pkgs/tools/networking/jwhois/default.nix
> @@ -15,6 +15,8 @@ stdenv.mkDerivation {
>  
>    patches = [ ./connect.patch ./service-name.patch ];
>  
> +  makeFlags = [ "AR=${stdenv.cc.targetPrefix}ar" ];

`stdenv.cc.bintools.targetPrefix`
