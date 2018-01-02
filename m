From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: Do not force numpy support from 1.65
Date: Tue, 02 Jan 2018 23:25:44 +0000
Message-ID: <33359.rc159338085@nixpkgs.nixlore.dev>
In-Reply-To: <33359.patch.00b038a3f829@nixpkgs.nixlore.dev>
References: <33359@nixpkgs.nixlore.dev> <33359.patch.00b038a3f829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33359#discussion_r159338085
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/1.65.nix b/pkgs/development/libraries/boost/1.65.nix
> @@ -9,6 +9,4 @@ callPackage ./generic.nix (args // rec {
>      sha256 = "9807a5d16566c57fd74fb522764e0b134a8bbe6b6e8967b83afefd30dcd3be81";
>    };
>  
> -  enableNumpy = args.enableNumpy or true;

`enableNumpy = args.enableNumpy or `stdenv.hostPlatform == stdenv.buildPlatform;`
