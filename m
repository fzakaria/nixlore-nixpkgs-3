From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lief: don't build Python bindings when cross-compiling
Date: Sun, 27 Dec 2026 11:35:12 +0000
Message-ID: <598691.rc5066032868@nixpkgs.nixlore.dev>
In-Reply-To: <598691.patch.bf6fbbfa8b8f@nixpkgs.nixlore.dev>
References: <598691@nixpkgs.nixlore.dev> <598691.patch.bf6fbbfa8b8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598691#discussion_r5066032868
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lief/package.nix b/pkgs/by-name/li/lief/package.nix
> @@ -8,7 +8,9 @@
>    nix-update-script,
>    testers,
>    validatePkgConfig,
> -  withPython ? true,
> +  # nanobind needs to run the target Python interpreter, which CMake's
> +  # FindPython refuses to do when cross-compiling. Request explicitly if needed.
> +  withPython ? stdenv.hostPlatform == stdenv.buildPlatform,

the comment says "target Python", but the conditional uses `stdenv.hostPlatform` (not `stdenv.targetPlatform`). 

i think the conditional is correct and it's just the comment which needs updating.
