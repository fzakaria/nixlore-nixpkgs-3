From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Coq: minor refactoring
Date: Sun, 15 Jan 2017 14:10:01 +0000
Message-ID: <21879.rc96138664@nixpkgs.nixlore.dev>
In-Reply-To: <21879.patch.9b949be617ec@nixpkgs.nixlore.dev>
References: <21879@nixpkgs.nixlore.dev> <21879.patch.9b949be617ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21879#discussion_r96138664
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16929,13 +16929,8 @@ in
>    };
>    coq_8_5 = callPackage ../applications/science/logic/coq {
>      version = "8.5pl3";
> -    inherit (ocamlPackages) ocaml findlib lablgtk;

I see, so indeed this makes the `all-packages.nix` cleaner. If this can be extended to other packages as well?
