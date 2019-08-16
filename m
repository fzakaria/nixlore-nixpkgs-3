From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bazel test shebangs
Date: Fri, 16 Aug 2019 15:10:07 +0000
Message-ID: <66723.rc314763384@nixpkgs.nixlore.dev>
In-Reply-To: <66723.patch.1f3187c1b2ae@nixpkgs.nixlore.dev>
References: <66723@nixpkgs.nixlore.dev> <66723.patch.1f3187c1b2ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66723#discussion_r314763384
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -202,6 +202,7 @@ stdenv.mkDerivation rec {
>              # about why to create a subdir for the workspace.
>              cp -r ${workspaceDir} wd && chmod u+w wd && cd wd
>  
> +            BAZEL_EXTRACTED=${be.install_dir}

Can you pass it through at the nix level instead? You can pass it to the callPackage of `shebang` instead, then it’s less indirect and we drop to the bash level at the last possible moment.
