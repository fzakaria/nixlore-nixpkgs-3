From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: accept developmentPrefix and send `pip` output to stderr
Date: Mon, 23 Jan 2017 17:42:08 +0000
Message-ID: <22015.rc97373971@nixpkgs.nixlore.dev>
In-Reply-To: <22015.patch.b4b062dc1616@nixpkgs.nixlore.dev>
References: <22015@nixpkgs.nixlore.dev> <22015.patch.b4b062dc1616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22015#discussion_r97373971
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/build-python-package-setuptools.nix b/pkgs/development/interpreters/python/build-python-package-setuptools.nix
> @@ -13,6 +13,7 @@
>  , preShellHook ? ""
>  # Execute after shell hook
>  , postShellHook ? ""
> +, developmentPrefix ? ""

By reading this variable name I'm not able to infer what it's doing.

Shouldn't the dependencies be packaged in their own derivation instead of running `pip install` in the shellHook?
