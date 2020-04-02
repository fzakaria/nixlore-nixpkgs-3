From: "gnprice" <gnprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2,libxslt: fix pythonSupport=false override
Date: Thu, 02 Apr 2020 06:31:15 +0000
Message-ID: <83737.rc402079664@nixpkgs.nixlore.dev>
In-Reply-To: <83737.patch.b6187aa5967e@nixpkgs.nixlore.dev>
References: <83737@nixpkgs.nixlore.dev> <83737.patch.b6187aa5967e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83737#discussion_r402079664
X-GitHub-Login: gnprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxslt/default.nix b/pkgs/development/libraries/libxslt/default.nix
> @@ -3,9 +3,6 @@
>  , pythonSupport ? stdenv.buildPlatform == stdenv.hostPlatform
>  }:
>  
> -assert pythonSupport -> python != null;

I *think*, if I've understood correctly in my reading of the linked issues, that the reason for deleting this line is that it actually wasn't doing anything at all, because `python` will never be `null`. Is that right? Or was this line also causing problems of its own?
