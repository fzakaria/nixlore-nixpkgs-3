From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sigal: 2.0 -> 2.1
Date: Sun, 23 Aug 2020 17:50:46 +0000
Message-ID: <88759.rc475246679@nixpkgs.nixlore.dev>
In-Reply-To: <88759.patch.de9a31b44f64@nixpkgs.nixlore.dev>
References: <88759@nixpkgs.nixlore.dev> <88759.patch.de9a31b44f64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88759#discussion_r475246679
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6605,7 +6605,9 @@ in
>  
>    sieve-connect = callPackage ../applications/networking/sieve-connect {};
>  
> -  sigal = callPackage ../applications/misc/sigal { };
> +  sigal = callPackage ../applications/misc/sigal {
> +    inherit (python.passthru) pythonAtLeast;

No need for this line now. Also, can you squash the commits already?
