From: "bnikolic" <bnikolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: Do not force numpy support from 1.65
Date: Tue, 02 Jan 2018 23:41:50 +0000
Message-ID: <33359.rc159340085@nixpkgs.nixlore.dev>
In-Reply-To: <33359.rc159338085@nixpkgs.nixlore.dev>
References: <33359@nixpkgs.nixlore.dev> <33359.rc159338085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33359#discussion_r159340085
X-GitHub-Login: bnikolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/1.65.nix b/pkgs/development/libraries/boost/1.65.nix
> @@ -9,6 +9,4 @@ callPackage ./generic.nix (args // rec {
>      sha256 = "9807a5d16566c57fd74fb522764e0b134a8bbe6b6e8967b83afefd30dcd3be81";
>    };
>  
> -  enableNumpy = args.enableNumpy or true;

Yes could do this but it is not ideal: the same  logic is repeated in the generic.nix and for each version. And the proper logic would also take into account if enablePython is passed into args: if that is false, enableNumpy should be false too. 

Ideally it could all be handled in generic.nix?
