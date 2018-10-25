From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add pkgs.nixosTest
Date: Thu, 25 Oct 2018 12:48:40 +0000
Message-ID: <47684.rc228158249@nixpkgs.nixlore.dev>
In-Reply-To: <47684.patch.5a8bddf16c60@nixpkgs.nixlore.dev>
References: <47684@nixpkgs.nixlore.dev> <47684.patch.5a8bddf16c60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47684#discussion_r228158249
X-GitHub-Login: Profpatsch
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

Hm, the function only accepts one test. I don’t know how much sharing is done internally, this might mean a hefty evaluation for each test if you want to run multiple tests. cc @aszlig maybe.
