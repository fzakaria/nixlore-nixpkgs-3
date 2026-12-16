From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Wed, 16 Dec 2026 16:56:48 +0000
Message-ID: <432526.rc4949793668@nixpkgs.nixlore.dev>
In-Reply-To: <432526.patch.9f0f66dec212@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev> <432526.patch.9f0f66dec212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526#discussion_r4949793668
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216165648.UasRWV5SL58un0DvldvsWd46WUoCNQkvYGCDvLCzqrQ@z>

> diff --git a/pkgs/by-name/sd/sdformat/package.nix b/pkgs/by-name/sd/sdformat/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +
> +  strictDeps = true;
> +
> +  separateDebugInfo = true;
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "BUILD_TESTING" true)
> +    (lib.cmakeBool "USE_INTERNAL_URDF" true)

What does the `USE_INTERNAL_URDF` flag do and why is it needed?
