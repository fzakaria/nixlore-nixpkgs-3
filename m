From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Declare several versions of OCamlformat
Date: Mon, 25 May 2020 19:41:51 +0000
Message-ID: <88799.rc430057288@nixpkgs.nixlore.dev>
In-Reply-To: <88799.rc430015305@nixpkgs.nixlore.dev>
References: <88799@nixpkgs.nixlore.dev> <88799.rc430015305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88799#discussion_r430057288
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9078,7 +9078,13 @@ in
>  
>    ocaml-crunch = ocamlPackages.crunch.bin;
>  
> -  ocamlformat = callPackage ../development/tools/ocaml/ocamlformat { };
> +  ocamlformat_0_11_0 = callPackage ../development/tools/ocaml/ocamlformat/0.11.0.nix { };

We have a script that is scraping OCamlformat configs on Github: https://gist.github.com/Julow/110dc94308d6078225e0665e3eccd433

Here are the most used versions as of now (the script may miss some projects and a lot of project don't declare the version they use):
```
  28 version = 0.14.1
  26 version = 0.13.0
  21 version = 0.12
  16 version = 0.11.0
  12 version = 0.14.2
   7 version = 0.9
   5 version = 0.14.0
```

0.11.0 is still used by a lot of projects but it is reasonable to remove it if less is better.
