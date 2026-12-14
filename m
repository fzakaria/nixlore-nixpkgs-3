From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchGoModules: init, add consumer
Date: Mon, 14 Dec 2026 08:41:59 +0000
Message-ID: <578640.rc4910229921@nixpkgs.nixlore.dev>
In-Reply-To: <578640.rc4909995612@nixpkgs.nixlore.dev>
References: <578640@nixpkgs.nixlore.dev> <578640.rc4909995612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578640#discussion_r4910229921
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214084159.RoPtm9NbF-BpDJYNlPBmMMA6_61wUfvNDTe1tZh0B_M@z>

> diff --git a/pkgs/build-support/go/fetchGoModules.nix b/pkgs/build-support/go/fetchGoModules.nix
> @@ -0,0 +1,153 @@
> [...]
> +  gitMinimal,
> +  lib,
> +  stdenv,
> +}:
> +
> +lib.extendMkDerivation {
> +  constructDrv = stdenv.mkDerivation;
> +

> referencing them by argument rather than `finalAttrs`

This sacrifices `<pkg>.overrideAttrs` overridability, which is not worth it.
