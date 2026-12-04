From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Fri, 04 Dec 2026 22:22:25 +0000
Message-ID: <432526.rc4806690928@nixpkgs.nixlore.dev>
In-Reply-To: <432526.patch.84421d75954c@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev> <432526.patch.84421d75954c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526#discussion_r4806690928
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204222225.d7qj68I0SqM_FCZwvJX8yinT4fAW5yTl5Az27LXWxho@z>

> diff --git a/pkgs/by-name/sd/sdformat/package.nix b/pkgs/by-name/sd/sdformat/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  stdenv,
> +  testers,
> +  tinyxml-2,
> +  urdfdom,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  __structuredAttrs = true;

The ordering here is a bit weird and unintuitive. #387072 not withstanding, this is the ordering I personally tend to use:

pname,
version,
(if python) pyproject,
src / unpackPhase stuff,
patches / patchPhase stuff,
configure flags stuff like cmakeFlags / configurePhase stuff / strictDeps / structuredAttrs / separateDebugInfo / nativeBuildInputs / buildInputs / checkInputs / buildPhase stuff (basically the meat of the derivation),
any installPhase stuff,
any checkPhase stuff,
any installCheckPhase stuff,
passthru,
env,
meta

You're welcome to use any ordering / grouping you'd like, but there does have to be some logic to how things are grouped and ordered.
