From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tangled-knot, tangled-bobbin, tangled-spindle: init at 1.20.2
Date: Tue, 22 Dec 2026 08:50:41 +0000
Message-ID: <605737.rc5014265445@nixpkgs.nixlore.dev>
In-Reply-To: <605737.patch.580e10e09d9d@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev> <605737.patch.580e10e09d9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737#discussion_r5014265445
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222085041.moftu00EPO2ecb1pLNm3UI3SEXedPz7HP9M3qteG_F0@z>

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

This should be handled by a custom update script to ensure it automatically stays in sync, but that can be done in a follow-up PR
