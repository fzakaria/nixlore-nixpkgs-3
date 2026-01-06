From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: Refactor common writing code into writeImageStream
Date: Tue, 06 Jan 2026 14:35:46 +0000
Message-ID: <453923.rc2665136377@nixpkgs.nixlore.dev>
In-Reply-To: <453923.patch.65ac888ccc32@nixpkgs.nixlore.dev>
References: <453923@nixpkgs.nixlore.dev> <453923.patch.65ac888ccc32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453923#discussion_r2665136377
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260106143546.bcMjbr-RCk5b8_kY5pMsrWX04NoCSKvFUsLvVTMFQ-E@z>

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -1508,6 +1516,81 @@ The environment in the image doesn't match `nix-shell` or `nix-build` exactly, a
> [...]
> +
> +`writeImageStream` takes an executable that outputs an image stream (e.g. `streamLayeredImage`, `streamNixShellImage`) and writes a Docker-compatible repository tarball with optional compression.
> +
> +This is preferred over helpers that create an image stream internally and return its compressor derivation (e.g. `buildLayeredImage`, `buildNixShellImage`) because streams can be composed with overrides.
> +
> +### Inputs {#ssec-pkgs-dockerTools-writeImageStream-inputs}
> +
> +`stream` (Path)

Not sure if it's confusing, but this is not the actual literal stream (although then it would have to be "captured" as a file anyway...).
Maybe `streamableImage` is an improvement?
This would then also apply to the passthru attr.
