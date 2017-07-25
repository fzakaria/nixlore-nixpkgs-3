From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Envoy: init at 1.3.0
Date: Tue, 25 Jul 2017 06:32:49 +0000
Message-ID: <27629.rc129222059@nixpkgs.nixlore.dev>
In-Reply-To: <27629.patch.e50f3d37e9c3@nixpkgs.nixlore.dev>
References: <27629@nixpkgs.nixlore.dev> <27629.patch.e50f3d37e9c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27629#discussion_r129222059
X-GitHub-Login: Mic92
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

we use _fortify_source=2 right?
