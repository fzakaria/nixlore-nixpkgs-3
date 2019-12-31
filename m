From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlab: 1.7.0 -> 1.9.0
Date: Tue, 31 Dec 2019 16:48:14 +0000
Message-ID: <76730.rc362246909@nixpkgs.nixlore.dev>
In-Reply-To: <76730.rc362210452@nixpkgs.nixlore.dev>
References: <76730@nixpkgs.nixlore.dev> <76730.rc362210452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76730#discussion_r362246909
X-GitHub-Login: kira-bruneau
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

I removed them because they aren't used/available anymore. The reason the build started to fail was because `citeproc-js` was replaced with `citeproc-rs`. See https://github.com/latex-lsp/texlab/commit/5a3e52a1f09c660dca467bf1aea200e9dad30297.

I'm not sure how to patch the dependencies of a rust package, so I'm just waiting for the changes to be fixed upstream. Then I will switch the derivation to use the main repo instead of my fork.
