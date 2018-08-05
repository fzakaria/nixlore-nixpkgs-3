From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Make python{2,3} version explicit
Date: Sun, 05 Aug 2018 15:54:00 +0000
Message-ID: <44446.rc207740835@nixpkgs.nixlore.dev>
In-Reply-To: <44446.patch.c8784f9cd800@nixpkgs.nixlore.dev>
References: <44446@nixpkgs.nixlore.dev> <44446.patch.c8784f9cd800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44446#discussion_r207740835
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/searx/default.nix b/pkgs/servers/web-apps/searx/default.nix
> @@ -34,6 +34,9 @@ buildPythonApplication rec {
>  
>    checkInputs = [ splinter mock plone-testing robotsuite unittest2 ];
>  
> +  # test TestPubmedEngine is failing
> +  doCheck = false;

Might be better to just remove the single test in `postPatch`.
~However, I'm not able to test this because `searx` does not build.~
EDIT: It requires additional `checkInputs`.
