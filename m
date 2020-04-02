From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2,libxslt: fix pythonSupport=false override
Date: Thu, 02 Apr 2020 06:45:12 +0000
Message-ID: <83737.rc402085179@nixpkgs.nixlore.dev>
In-Reply-To: <83737.rc402079664@nixpkgs.nixlore.dev>
References: <83737@nixpkgs.nixlore.dev> <83737.rc402079664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83737#discussion_r402085179
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxslt/default.nix b/pkgs/development/libraries/libxslt/default.nix
> @@ -3,9 +3,6 @@
>  , pythonSupport ? stdenv.buildPlatform == stdenv.hostPlatform
>  }:
>  
> -assert pythonSupport -> python != null;

It's being removed because it prevents one from overriding the expression.
