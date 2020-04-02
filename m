From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2,libxslt: fix pythonSupport=false override
Date: Thu, 02 Apr 2020 06:57:03 +0000
Message-ID: <83737.rc402090320@nixpkgs.nixlore.dev>
In-Reply-To: <83737.rc402079664@nixpkgs.nixlore.dev>
References: <83737@nixpkgs.nixlore.dev> <83737.rc402079664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83737#discussion_r402090320
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxslt/default.nix b/pkgs/development/libraries/libxslt/default.nix
> @@ -3,9 +3,6 @@
>  , pythonSupport ? stdenv.buildPlatform == stdenv.hostPlatform
>  }:
>  
> -assert pythonSupport -> python != null;

This particular line does not prevent overriding. In principle we can keep it, but I would like to know what problem this assertion prevents.
