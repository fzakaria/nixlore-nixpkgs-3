From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlab: 1.7.0 -> 1.9.0
Date: Tue, 31 Dec 2019 17:34:42 +0000
Message-ID: <76730.rc362253469@nixpkgs.nixlore.dev>
In-Reply-To: <76730.rc362210452@nixpkgs.nixlore.dev>
References: <76730@nixpkgs.nixlore.dev> <76730.rc362210452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76730#discussion_r362253469
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texlab/default.nix b/pkgs/development/tools/misc/texlab/default.nix
> @@ -3,32 +3,23 @@
> [...]
>    buildInputs = stdenv.lib.optionals stdenv.isDarwin [ Security ];
>  
> -  preBuild = ''
> -    rm build.rs
> -    ln -s ${texlab-citeproc-build-deps}/lib/node_modules/citeproc/node_modules src/citeproc/js
> -    (cd src/citeproc/js && npm run dist)
> -  '';
> -

Right... I see! so all good then. Now that your upstream version bump PR was merged you'll update the source right?
