From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-runner: add package and service
Date: Wed, 21 Sep 2016 09:40:14 +0000
Message-ID: <18694.rc79795338@nixpkgs.nixlore.dev>
In-Reply-To: <18694.rc79784281@nixpkgs.nixlore.dev>
References: <18694@nixpkgs.nixlore.dev> <18694.rc79784281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18694#discussion_r79795338
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/gitlab-runner/default.nix b/pkgs/development/tools/continuous-integration/gitlab-runner/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  buildInputs = [ go-bindata ];
> +
> +  preBuild = ''
> +    (
> +    # go-bindata names the assets after the filename thus we create a symlink with the name we want
> +    cd go/src/${goPackagePath}
> +    ln -sf $docker_x86_64 prebuilt-x86_64.tar.xz
> +    ln -sf $docker_arm prebuilt-arm.tar.xz

You are right. I don't think it is a functional difference, but for consistency I will change it.
