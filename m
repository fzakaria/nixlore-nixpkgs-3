From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Tue, 18 Mar 2025 10:46:11 +0000
Message-ID: <67576.rc2000738359@nixpkgs.nixlore.dev>
In-Reply-To: <67576.patch.79e6d159bf96@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev> <67576.patch.79e6d159bf96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#discussion_r2000738359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -135,84 +173,144 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      "--libdir=\${exec_prefix}/lib"
> +      "-Dbug-report-url=https://github.com/NixOS/nixpkgs/issues/new"
> +      "-Dicc-directory=/run/current-system/sw/share/color/icc"
> +      "-Dcheck-update=no"
> +      # Not very important to do downstream, save a dependency.
> +      "-Dappdata-test=disabled"
> +      # Not yet packaged.
> +      "-Dilbm=disabled"

Is it this https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/li/libilbm/package.nix ?
