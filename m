From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mcp-atlassian: init at 0.24.8
Date: Thu, 08 Oct 2026 08:18:17 +0000
Message-ID: <567590.rc4216610950@nixpkgs.nixlore.dev>
In-Reply-To: <567590.rc4195308089@nixpkgs.nixlore.dev>
References: <567590@nixpkgs.nixlore.dev> <567590.rc4195308089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567590#discussion_r4216610950
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261008081817.bYth3ZqBRqbzABHUJF61tig2aT5SGGn-Q14jYpKRMRc@z>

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

OK I updated https://github.com/NixOS/nixpkgs/pull/571501, once that merged this can be simplified to a single shared patch. Until that PR lands, we still need the patch command here.
