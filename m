From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Envoy: init at 1.3.0
Date: Tue, 25 Jul 2017 06:38:12 +0000
Message-ID: <27629.rc129222714@nixpkgs.nixlore.dev>
In-Reply-To: <27629.rc129222059@nixpkgs.nixlore.dev>
References: <27629@nixpkgs.nixlore.dev> <27629.rc129222059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27629#discussion_r129222714
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/envoy/nixos.patch b/pkgs/tools/networking/envoy/nixos.patch
> @@ -0,0 +1,24 @@
> [...]
> +       ] + (["-Wthread-safety", "-Wself-assign"] if darwin else [
> +           "-B" + str(repository_ctx.path(cc).dirname),
> +@@ -365,10 +367,6 @@ def _opt_content(darwin):
> +           # Profile first and / or use FDO if you need better performance than this.
> +           "-O2",
> + 
> +-          # Security hardening on by default.
> +-          # Conservative choice; -D_FORTIFY_SOURCE=2 may be unsafe in some cases.

Yeah. Bazel tries to unset that option somewhere, and then `gcc` complains loudly.

At the moment I have `hardeningDisable = "all"` set, but I don't think that's applying (because, IIUC, the `bazel` is clearing the environment) -- the net effect being that I think our hardening is applying any way.
