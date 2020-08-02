From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acl2: build standard library as well
Date: Sun, 02 Aug 2020 05:44:43 +0000
Message-ID: <85903.rc464035021@nixpkgs.nixlore.dev>
In-Reply-To: <85903.patch.9a32d3d136b9@nixpkgs.nixlore.dev>
References: <85903@nixpkgs.nixlore.dev> <85903.patch.9a32d3d136b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85903#discussion_r464035021
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9612,6 +9612,7 @@ in
>    ### DEVELOPMENT / INTERPRETERS
>  
>    acl2 = callPackage ../development/interpreters/acl2 { };
> +  acl2-minimal = callPackage ../development/interpreters/acl2 { certifyBooks = false; };

Are using this? Otherwise I would propose to not build this at all and just have the option so that someone can use `acl2.override ({ certifyBooks = false; })`
