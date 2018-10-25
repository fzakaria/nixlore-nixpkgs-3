From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add pkgs.nixosTest
Date: Thu, 25 Oct 2018 13:53:39 +0000
Message-ID: <47684.rc228181812@nixpkgs.nixlore.dev>
In-Reply-To: <47684.rc228158249@nixpkgs.nixlore.dev>
References: <47684@nixpkgs.nixlore.dev> <47684.rc228158249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47684#discussion_r228181812
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22068,6 +22068,57 @@ with pkgs;
> [...]
> +          loadedTest = if builtins.typeOf test == "path"
> +                       then import test
> +                       else test;
> +          calledTest = if pkgs.lib.isFunction loadedTest
> +                       then callPackage loadedTest {}
> +                       else loadedTest;
> +        in
> +          nixosTesting.makeTest calledTest;

This reuses an applied Nixpkgs (`pkgs`), so that will be efficient. Evaluation nixos configurations is inevitable because each machine in a nixos test is unique.
