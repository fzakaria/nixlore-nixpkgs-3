From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Sage on nixos
Date: Thu, 28 Jun 2018 19:19:50 +0000
Message-ID: <39981.rc198956330@nixpkgs.nixlore.dev>
In-Reply-To: <39981.rc198915973@nixpkgs.nixlore.dev>
References: <39981@nixpkgs.nixlore.dev> <39981.rc198915973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39981#discussion_r198956330
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/sage-env.nix b/pkgs/applications/science/math/sage/sage-env.nix
> @@ -0,0 +1,158 @@
> [...]
> +}:
> +
> +let
> +  runtimepath = (lib.makeBinPath ([
> +    "@sage-local@"
> +    "@sage-local@/build"
> +    pythonEnv
> +    python3.buildEnv # empty env to clear PYTHONHOME

No, because then `wrapper.nix` won't be used and `PYTHONHOME` won't be re-set, see
https://github.com/NixOS/nixpkgs/blob/57bccb3cb8f6b5dea5c315fcaabdb992498b9314/pkgs/development/interpreters/python/wrapper.nix#L35

If I recall correctly that is important because sage calls the python3 binary from within python2. That means the python2 `PYTHONHOME` will be set and confuse python3.

The comment isn't very helpful though, I'll add more clarification.
