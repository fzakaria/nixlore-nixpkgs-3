From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add pkgs.nixosTest
Date: Thu, 25 Oct 2018 12:46:19 +0000
Message-ID: <47684.rc228157473@nixpkgs.nixlore.dev>
In-Reply-To: <47684.patch.5a8bddf16c60@nixpkgs.nixlore.dev>
References: <47684@nixpkgs.nixlore.dev> <47684.patch.5a8bddf16c60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47684#discussion_r228157473
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22068,6 +22068,57 @@ with pkgs;
> [...]
> +      test:
> +        let
> +          loadedTest = if builtins.typeOf test == "path"
> +                       then import test
> +                       else test;
> +          calledTest = if pkgs.lib.isFunction loadedTest
> +                       then callPackage loadedTest {}
> +                       else loadedTest;

Are these really necessary? The user can add the `import` and `callPackage` if needed. Plus, if I see this correctly, the global `callPackage` from `all-packages.nix` is used here, which is scoped to a specific version of `pkgs`.
