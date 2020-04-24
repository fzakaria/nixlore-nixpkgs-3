From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] reason-language-server: init at 1.7.8
Date: Fri, 24 Apr 2020 10:20:14 +0000
Message-ID: <85841.rc414464580@nixpkgs.nixlore.dev>
In-Reply-To: <85841.rc413475331@nixpkgs.nixlore.dev>
References: <85841@nixpkgs.nixlore.dev> <85841.rc413475331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85841#discussion_r414464580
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

I think there's an argument that `reason` shouldn't be a part of `ocamlPackages` to be made - seems like the use case of compiling `reason` against different sets of `ocamlPackages` is going to be a lot more common than overriding specific dependencies, and it is supposed to be its own whole ecosystem.

> Does the user of reason-language-server care about the version of OCaml that is used to build it? (i.e., does RLS behave differently depending on the version of OCaml used to build it?) Programs that use native OCaml serialization often do (for instance: unison, Coq, merlin).

I'm not sure of the answer to this question. Someone who has used reason more should weigh in.
