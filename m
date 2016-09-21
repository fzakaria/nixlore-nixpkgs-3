From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-runner: add package and service
Date: Wed, 21 Sep 2016 19:31:24 +0000
Message-ID: <18694.rc79913989@nixpkgs.nixlore.dev>
In-Reply-To: <18694.patch.373b37f179d1@nixpkgs.nixlore.dev>
References: <18694@nixpkgs.nixlore.dev> <18694.patch.373b37f179d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18694#discussion_r79913989
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/gitlab-runner/default.nix b/pkgs/development/tools/continuous-integration/gitlab-runner/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +        -o executors/docker/bindata.go \
> +        prebuilt-x86_64.tar.xz \
> +        prebuilt-arm.tar.xz
> +    )
> +  '';
> +
> +  postInstall = ''
> +    install -d $out/bin

Do I need to put ${out} here?
