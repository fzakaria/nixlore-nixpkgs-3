From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mcp-atlassian: init at 0.25.2
Date: Wed, 07 Oct 2026 20:52:03 +0000
Message-ID: <567590.rc4211855437@nixpkgs.nixlore.dev>
In-Reply-To: <567590.rc4195308089@nixpkgs.nixlore.dev>
References: <567590@nixpkgs.nixlore.dev> <567590.rc4195308089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567590#discussion_r4211855437
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261007205203.DV7Bl8f4pO6IVjmUpdeuWRCUFjTxZn_RxY7aOQ4q7I4@z>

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

That seems to have worked, but it needs updating all these `framework-` packages in one go, so I'll prepare a separate PR with the `pyobjc-core` and `pyobjc-framework-*` updates only.
