From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyre: 0.9.0 -> 0.11.0
Date: Sun, 09 Sep 2018 13:33:03 +0000
Message-ID: <46393.rc216157512@nixpkgs.nixlore.dev>
In-Reply-To: <46393.patch.9110f768cf40@nixpkgs.nixlore.dev>
References: <46393@nixpkgs.nixlore.dev> <46393.patch.9110f768cf40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46393#discussion_r216157512
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pyre/default.nix b/pkgs/development/tools/pyre/default.nix
> @@ -41,13 +49,15 @@ in stdenv.mkDerivation {
>      export HOME=.
>  
>      # "external" because https://github.com/facebook/pyre-check/pull/8/files
> -    sed "s/%VERSION%/external ${version}/" Makefile.template > Makefile
> +    sed "s/%VERSION%/external ${pyre-version}/" Makefile.template > Makefile

I have not found %VERSION% in this file.
