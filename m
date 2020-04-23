From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] reason-language-server: init at 1.7.8
Date: Thu, 23 Apr 2020 14:10:15 +0000
Message-ID: <85841.rc413828207@nixpkgs.nixlore.dev>
In-Reply-To: <85841.rc413475331@nixpkgs.nixlore.dev>
References: <85841@nixpkgs.nixlore.dev> <85841.rc413475331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85841#discussion_r413828207
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1354,6 +1354,11 @@ in
>  
>    bs-platform = callPackage ../development/compilers/bs-platform {};
>  
> +  reason-language-server = callPackage ../development/tools/reason-language-server {
> +    ocamlPackages = ocaml-ng.ocamlPackages_4_08;
> +    inherit (ocaml-ng.ocamlPackages_4_08) buildDunePackage;
> +  };
> +

The problem is that there is no `maximumOCamlVersion` argument anywhere - `reason-language-server` works with OCaml versions before 4.09. I don't know the ocaml infrastructure well at all (this is my first look at it), so I would really appreciate it if someone more knowledgeable could maybe add a commit to this pr if this is something that requires changes.
