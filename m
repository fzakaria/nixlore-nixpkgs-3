From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mcp-atlassian: init at 0.24.8
Date: Wed, 07 Oct 2026 20:42:25 +0000
Message-ID: <567590.rc4211764440@nixpkgs.nixlore.dev>
In-Reply-To: <567590.rc4195308089@nixpkgs.nixlore.dev>
References: <567590@nixpkgs.nixlore.dev> <567590.rc4195308089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567590#discussion_r4211764440
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261007204225.7NdMeb_70358VZlIZIaf1cMFx9w8XrTDzh8_2X0VrD8@z>

> diff --git a/pkgs/development/python-modules/pyobjc-framework-SystemConfiguration/default.nix b/pkgs/development/python-modules/pyobjc-framework-SystemConfiguration/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  buildInputs = [ darwin.libffi ];
> +
> +  nativeBuildInputs = [ darwin.DarwinTools ];
> +
> +  nativeCheckInputs = [ unittestCheckHook ];
> +
> +  # See https://github.com/ronaldoussoren/pyobjc/pull/641. Unfortunately, we

I think it was fixed indeed, so I'll attempt to update `pyobjc-core` to `12.2.2` using nix-update, then we should be able to remove these patches from other modules as well.

With the current nixpkgs `pyobjc-core` the patch is still necessary.
