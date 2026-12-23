From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tangled-knot, tangled-bobbin: init at 1.21.0, tangled-spindle: init at 1.20.2, nixos/tangled-knot, nixos/tangled-bobbin, nixos/tangled-spindle: init module
Date: Wed, 23 Dec 2026 21:00:27 +0000
Message-ID: <605737.rc5038553718@nixpkgs.nixlore.dev>
In-Reply-To: <605737.patch.d8f57e987004@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev> <605737.patch.d8f57e987004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737#discussion_r5038553718
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223210027.1DORYOthHUXcl1jsawHluB2_O7UBbJ0tKKrpLahVUlA@z>

> diff --git a/pkgs/by-name/ta/tangled-knot/package.nix b/pkgs/by-name/ta/tangled-knot/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  __darwinAllowLocalNetworking = true;
> +
> +  passthru = {
> +    tests.nixos = nixosTests.tangled-knot;
> +    updateScript = nix-update-script {
> +      extraArgs = [
> +        "--version-regex"
> +        "v(\\d+\\.\\d+\\.\\d+)$"

```suggestion
        "^knot-v(\\d+\\.\\d+\\.\\d+)$"
```
