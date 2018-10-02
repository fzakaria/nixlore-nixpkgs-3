From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slic3r-prusa3d: 1.40.1 -> 1.41.0
Date: Tue, 02 Oct 2018 16:17:28 +0000
Message-ID: <44077.rc222018389@nixpkgs.nixlore.dev>
In-Reply-To: <44077.rc221732656@nixpkgs.nixlore.dev>
References: <44077@nixpkgs.nixlore.dev> <44077.rc221732656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44077#discussion_r222018389
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/slic3r/prusa3d.nix b/pkgs/applications/misc/slic3r/prusa3d.nix
> @@ -72,6 +76,8 @@ stdenv.mkDerivation rec {
>      XMLSAX
>    ]);
>  
> +  NLOPT = "${nlopt}";

Tests are somewhat of a special case: They can only be run when host == target anyways. Since they are run at "runtime", they technically should go to the `buildInputs`. Sometimes I also define `checkInputs` and then do `buildInputs = [ ... ] ++ checkInputs` for clarity.
