From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpy2: unbreak build
Date: Wed, 11 Apr 2018 23:19:34 +0000
Message-ID: <38814.rc180926052@nixpkgs.nixlore.dev>
In-Reply-To: <38814.patch.2dcb1026a335@nixpkgs.nixlore.dev>
References: <38814@nixpkgs.nixlore.dev> <38814.patch.2dcb1026a335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38814#discussion_r180926052
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12491,25 +12490,39 @@ in {
>    rpmfluff = callPackage ../development/python-modules/rpmfluff {};
>  
>    rpy2 = buildPythonPackage rec {

Can you also move it to an external file in `pkgs/development/python-modules` and reference it here with `callPackage`?
