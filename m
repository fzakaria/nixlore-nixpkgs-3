From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] test all postgresql versions, test server restart (#1735)
Date: Sat, 11 Feb 2017 13:37:18 +0000
Message-ID: <22655.rc100667629@nixpkgs.nixlore.dev>
In-Reply-To: <22655.rc100660501@nixpkgs.nixlore.dev>
References: <22655@nixpkgs.nixlore.dev> <22655.rc100660501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22655#discussion_r100667629
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql.nix b/nixos/tests/postgresql.nix
> @@ -1,26 +1,51 @@
> -import ./make-test.nix ({ pkgs, ...} : {
> +import ./make-test.nix ({ pkgs, ...} : 
> +let
> +  postgresql-versions = [

Hi @spinus good to see this patch! Instead of listing all the versions manually couldn't you use the set:

```nix
pkgs.callPackages ../../../pkgs/servers/sql/postgresql { }
```

? This would have the advantage that new postgresql versions will be tested automatically.
