From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhttpseverywhere: 0.4.5 -> 0.6.5
Date: Thu, 23 Nov 2017 20:03:40 +0000
Message-ID: <30352.rc152866594@nixpkgs.nixlore.dev>
In-Reply-To: <30352.rc147589637@nixpkgs.nixlore.dev>
References: <30352@nixpkgs.nixlore.dev> <30352.rc147589637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30352#discussion_r152866594
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libhttpseverywhere/default.nix b/pkgs/development/libraries/libhttpseverywhere/default.nix
> @@ -1,24 +1,33 @@
> [...]
>  
>    doCheck = true;
>  
>    checkPhase = "./httpseverywhere_test";
>  
> +  outputs = [ "out" "devdoc" ];
> +
> +  fixupPhase = ''

Right.  `_overrideFirst outputDevdoc "devdoc" REMOVE` means that developer docs are moved to `$devdoc` *if* it exists and removed otherwise.
