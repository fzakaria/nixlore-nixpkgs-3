From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: Refactor common writing code into writeImageStream
Date: Tue, 06 Jan 2026 14:31:08 +0000
Message-ID: <453923.rc2665121926@nixpkgs.nixlore.dev>
In-Reply-To: <453923.patch.65ac888ccc32@nixpkgs.nixlore.dev>
References: <453923@nixpkgs.nixlore.dev> <453923.patch.65ac888ccc32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453923#discussion_r2665121926
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260106143108.X_1oYy2R7PIb7yj62YfC5U1ZK0XTbmwhsPzNBpP4td0@z>

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -1508,6 +1516,81 @@ The environment in the image doesn't match `nix-shell` or `nix-build` exactly, a
>  
>    _Default value:_ `null`.
>  
> +## writeImageStream {#ssec-pkgs-dockerTools-writeImageStream}
> +
> +`writeImageStream` takes an executable that outputs an image stream (e.g. `streamLayeredImage`, `streamNixShellImage`) and writes a Docker-compatible repository tarball with optional compression.
> +
> +This is preferred over helpers that create an image stream internally and return its compressor derivation (e.g. `buildLayeredImage`, `buildNixShellImage`) because streams can be composed with overrides.

It's not entirely obvious what "compressor derivation" is.
Also let's pull those helpers to the front.

```suggestion
While helper functions are available that both configure the image and write it out, these do not support configuration overrides, so it may be preferable to use `writeImageStream` at the boundary of your expressions, while working with streaming derivations internally.
This way, you have more opportunities to override the image configurations.
```
