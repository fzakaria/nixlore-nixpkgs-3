From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] horizon-launcher: init at 0.2.109
Date: Tue, 15 Dec 2026 13:10:19 +0000
Message-ID: <602406.rc4929903670@nixpkgs.nixlore.dev>
In-Reply-To: <602406.patch.881ab167c642@nixpkgs.nixlore.dev>
References: <602406@nixpkgs.nixlore.dev> <602406.patch.881ab167c642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602406#discussion_r4929903670
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215131019.djm0crP4Kj7s0ByeGGq1YkD9X9D9reZ9TfwFjGx8oSg@z>

> diff --git a/pkgs/by-name/ho/horizon-launcher-unwrapped/package.nix b/pkgs/by-name/ho/horizon-launcher-unwrapped/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  udev,
> +  vulkan-loader,
> +  wayland,
> +  versionCheckHook,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {

suggestion: please add `__structuredAttrs = true;` to the derivation, see [NPV-166](https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166) for new packages.

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
  __structuredAttrs = true;
```
