From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framac: 18 -> 19 and update why3
Date: Thu, 01 Aug 2019 05:28:36 +0000
Message-ID: <63494.rc309527476@nixpkgs.nixlore.dev>
In-Reply-To: <63494.rc306510227@nixpkgs.nixlore.dev>
References: <63494@nixpkgs.nixlore.dev> <63494.rc306510227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63494#discussion_r309527476
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9144,7 +9144,9 @@ in
>    foreman = callPackage ../tools/system/foreman { };
>    goreman = callPackage ../tools/system/goreman { };
>  
> -  framac = callPackage ../development/tools/analysis/frama-c { };
> +  framac = callPackage ../development/tools/analysis/frama-c { 
> +    ocamlPackages = ocaml-ng.ocamlPackages_4_05;

I had some reason but I can't remember it, and it works now with 4.06.
