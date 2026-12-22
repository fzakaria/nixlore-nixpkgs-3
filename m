From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tangled-knot, tangled-bobbin, tangled-spindle: init at 1.20.2
Date: Tue, 22 Dec 2026 14:19:37 +0000
Message-ID: <605737.rc5018549498@nixpkgs.nixlore.dev>
In-Reply-To: <605737.rc5014265445@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev> <605737.rc5014265445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737#discussion_r5018549498
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222141937.XTCV6uxCVxXLMWCS_Voe68HLQXG2cfcG1uQ_3zkuL30@z>

> diff --git a/pkgs/by-name/ta/tangled-spindle/hydrant-ffi.nix b/pkgs/by-name/ta/tangled-spindle/hydrant-ffi.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "hydrant-ffi";
> +  version = "0-unstable-2026-10-21";
> +  __structuredAttrs = true;
> +
> +  # Must match the version of tangled.org/ptr.pet/hydrant pinned in tangled-spindle's go.mod,
> +  # since the Go bindings and this library share a C API

Do all the components need to be updated simultaneously to function? Should we use `_experimental-update-script-combinators`?
