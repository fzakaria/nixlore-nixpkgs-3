From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tangled-knot, tangled-bobbin: init at 1.21.0, tangled-spindle: init at 1.20.2, nixos/tangled-knot, nixos/tangled-bobbin, nixos/tangled-spindle: init module
Date: Tue, 22 Dec 2026 15:04:57 +0000
Message-ID: <605737.rc5019219414@nixpkgs.nixlore.dev>
In-Reply-To: <605737.rc5014265445@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev> <605737.rc5014265445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737#discussion_r5019219414
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222150457.PqX1q8MBNp-uq791V-rM8iuVncO_y-1qYkSo6eGjvbI@z>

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

Hydrant needs to be kept in sync with the commit rev used by spindle from what I understood, so that makes sense, but I wouldn't block on that. We can also add a second-step update script to handle the hydrant rev bump in a later PR.

Other than that, there is no real requirement for bobbin, knot, and spindle to be on the same version. There is a lot of mix and matching going on in the wild, with some people only hosting a knot and using the hosted bobbin and spindle for example, so some backwards compatibility is usually ensured.
