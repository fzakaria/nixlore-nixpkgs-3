From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: sh: fix (patch a test to be able to install again)
Date: Wed, 05 Jun 2019 14:55:36 +0000
Message-ID: <62667.rc290782823@nixpkgs.nixlore.dev>
In-Reply-To: <62667.rc290772110@nixpkgs.nixlore.dev>
References: <62667@nixpkgs.nixlore.dev> <62667.rc290772110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62667#discussion_r290782823
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sh/default.nix b/pkgs/development/python-modules/sh/default.nix
> @@ -11,7 +11,7 @@ buildPythonPackage rec {
>  
>    # Disable tests that fail on Darwin
>    # Some of the failures are due to Nix using GNU coreutils
> -  patches = [ ./disable-broken-tests-darwin.patch ];
> +  patches = [ ./disable-broken-tests.patch ];

I'll give it a try, it indeed seems to be exactly the same thing.

One question though: is a direct reference to a commit (part of a PR) on github something we can generally rely on existing in the future? Will such commits persist across a potential rewrite of the branch by the PR's author?
