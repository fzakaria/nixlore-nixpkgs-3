From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/multitouch: remove (properly known as mtrack)
Date: Mon, 20 Jan 2020 20:56:04 +0000
Message-ID: <78004.rc368722998@nixpkgs.nixlore.dev>
In-Reply-To: <78004.patch.b7b4e443fcb3@nixpkgs.nixlore.dev>
References: <78004@nixpkgs.nixlore.dev> <78004.patch.b7b4e443fcb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78004#discussion_r368722998
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17217,10 +17217,6 @@ in
>  
>    xf86_input_cmt = callPackage ../os-specific/linux/xf86-input-cmt { };
>  
> -  xf86_input_mtrack = callPackage ../os-specific/linux/xf86-input-mtrack { };
> -
> -  xf86_input_multitouch = callPackage ../os-specific/linux/xf86-input-multitouch { };

Replacing these with some `throws` and a good error message would be nice
