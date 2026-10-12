From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slycot: init at 0.7.1
Date: Mon, 12 Oct 2026 18:14:46 +0000
Message-ID: <421765.rc4251051906@nixpkgs.nixlore.dev>
In-Reply-To: <421765.rc4251048475@nixpkgs.nixlore.dev>
References: <421765@nixpkgs.nixlore.dev> <421765.rc4251048475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421765#discussion_r4251051906
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261012181446.rEqZwEedOPO0XBQE5GHEAlSwgR5QbDzlO8e9-eZe01Y@z>

> diff --git a/pkgs/development/python-modules/slycot/default.nix b/pkgs/development/python-modules/slycot/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    pytest-timeout
> +    pytestCheckHook
> +    scipy
> +  ];
> +
> +  postInstall = ''
> +    pythonRemoveTestsDir
> +  '';

AFAIK this is redundant: `buildPythonPackage` already adds `pythonRemoveTestsDirHook` by default, which runs `pythonRemoveTestsDir` in `postFixup` (the build log shows it executing twice):
https://github.com/NixOS/nixpkgs/blob/fa904bd1b6b99b97205517be102041579cc99a39/pkgs/development/interpreters/python/mk-python-derivation.nix#L306

It's also a no-op for this package, since it only removes the top-level `site-packages/tests`, and slycot's tests are installed at `site-packages/slycot/tests`.
