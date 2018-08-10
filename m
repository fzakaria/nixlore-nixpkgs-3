From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix evaluation of two tests
Date: Fri, 10 Aug 2018 13:01:25 +0000
Message-ID: <44870.rc209250696@nixpkgs.nixlore.dev>
In-Reply-To: <44870.patch.9375312ab933@nixpkgs.nixlore.dev>
References: <44870@nixpkgs.nixlore.dev> <44870.patch.9375312ab933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44870#discussion_r209250696
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/yabar.nix b/nixos/tests/yabar.nix
> @@ -1,4 +1,4 @@
> -import ./make-test.nix ({ pkgs, lib }:
> +import ./make-test.nix ({ pkgs, lib, system }:

could you add  `system ? builtins.currentSystem` here? Many tests do this, it makes them easier to run standalone (without `release.nix`).
