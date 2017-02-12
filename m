From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] test all postgresql versions, test server restart (#1735)
Date: Sun, 12 Feb 2017 11:21:41 +0000
Message-ID: <22655.rc100689374@nixpkgs.nixlore.dev>
In-Reply-To: <22655.rc100660501@nixpkgs.nixlore.dev>
References: <22655@nixpkgs.nixlore.dev> <22655.rc100660501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22655#discussion_r100689374
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql.nix b/nixos/tests/postgresql.nix
> @@ -1,26 +1,51 @@
> -import ./make-test.nix ({ pkgs, ...} : {
> +import ./make-test.nix ({ pkgs, ...} : 
> +let
> +  postgresql-versions = [

I agree, I think things come out cleaner as well (esp. the change on line 32).
