From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mcp-atlassian: init at 0.25.2
Date: Tue, 06 Oct 2026 12:43:56 +0000
Message-ID: <567590.rc4195390102@nixpkgs.nixlore.dev>
In-Reply-To: <567590.patch.173a72d5ae09@nixpkgs.nixlore.dev>
References: <567590@nixpkgs.nixlore.dev> <567590.patch.173a72d5ae09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567590#discussion_r4195390102
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261006124356.M9JYFRwRt3MkC6K5D5EOaqMaFYjFODmlpteXFQI_OwU@z>

> diff --git a/pkgs/development/python-modules/pyobjc-framework-SystemConfiguration/default.nix b/pkgs/development/python-modules/pyobjc-framework-SystemConfiguration/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  nativeCheckInputs = [ unittestCheckHook ];
> +
> +  # See https://github.com/ronaldoussoren/pyobjc/pull/641. Unfortunately, we
> +  # cannot just pull that diff with fetchpatch due to https://discourse.nixos.org/t/how-to-apply-patches-with-sourceroot/59727.
> +  postPatch = ''
> +    substituteInPlace pyobjc_setup.py \
> +      --replace-fail "-buildversion" "-buildVersion" \
> +      --replace-fail "-productversion" "-productVersion" \

Updating pyobjc-core to the latest then these substitution should be gone.
