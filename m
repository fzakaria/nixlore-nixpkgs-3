From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bazel test shebangs
Date: Mon, 19 Aug 2019 12:31:02 +0000
Message-ID: <66723.rc315184432@nixpkgs.nixlore.dev>
In-Reply-To: <66723.rc314763384@nixpkgs.nixlore.dev>
References: <66723@nixpkgs.nixlore.dev> <66723.rc314763384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66723#discussion_r315184432
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -202,6 +202,7 @@ stdenv.mkDerivation rec {
>              # about why to create a subdir for the workspace.
>              cp -r ${workspaceDir} wd && chmod u+w wd && cd wd
>  
> +            BAZEL_EXTRACTED=${be.install_dir}

Done, PTAL.
