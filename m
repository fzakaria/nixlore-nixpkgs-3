From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tangled-knot, tangled-bobbin: init at 1.21.0, tangled-spindle: init at 1.20.2, nixos/tangled-knot, nixos/tangled-bobbin, nixos/tangled-spindle: init module
Date: Tue, 22 Dec 2026 08:50:41 +0000
Message-ID: <605737.rc5014265445@nixpkgs.nixlore.dev>
In-Reply-To: <605737.patch.f88148ce4f21@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev> <605737.patch.f88148ce4f21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737#discussion_r5014265445
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222085041.WRABUGLtCxVGZOXqo35Qm-7r7eEc4KfBSvA28yEP47I@z>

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
