From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Sat, 19 Dec 2026 19:06:20 +0000
Message-ID: <432526.rc4989488767@nixpkgs.nixlore.dev>
In-Reply-To: <432526.patch.84421d75954c@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev> <432526.patch.84421d75954c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526#discussion_r4989488767
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219190620.ImBdTtdk7Rgpcn1AhF2hIawX9kaCtbVYvXDFVdDB4mE@z>

> diff --git a/pkgs/by-name/sd/sdformat/package.nix b/pkgs/by-name/sd/sdformat/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +  strictDeps = true;
> +
> +  separateDebugInfo = true;
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "BUILD_TESTING" true)
> +    # Use an internal copy of urdfdom 1.0.0 instead of looking for one installed in the system
> +    (lib.cmakeBool "USE_INTERNAL_URDF" withInternalURDFDom)

Packages in nixpkgs should never use vendored libraries.
