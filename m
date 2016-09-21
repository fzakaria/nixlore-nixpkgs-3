From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-runner: add package and service
Date: Wed, 21 Sep 2016 15:39:13 +0000
Message-ID: <18694.rc79864134@nixpkgs.nixlore.dev>
In-Reply-To: <18694.rc79833287@nixpkgs.nixlore.dev>
References: <18694@nixpkgs.nixlore.dev> <18694.rc79833287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18694#discussion_r79864134
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/gitlab-runner/default.nix b/pkgs/development/tools/continuous-integration/gitlab-runner/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    url = "https://gitlab-ci-multi-runner-downloads.s3.amazonaws.com/v${version}/docker/prebuilt-x86_64.tar.xz";
> +    sha256 = "108cszdn9616q5ls86hfcjvgh6cp8jb3g4h94c9ag63f0z8zxzx2";
> +  };
> +
> +  docker_arm = fetchurl {
> +    url = "https://gitlab-ci-multi-runner-downloads.s3.amazonaws.com/v${version}/docker/prebuilt-arm.tar.xz";
> +    sha256 = "0axiq9yxkybrdg0h59wr6jm2xq3aw8dwv7mqfk1a6k2j8bxk9z08";
> +  };

Sorry I'm now to nix so this is may be stupid questions. 
1. But if you say mkDerivation you mean buildGoPackae in this case?
2. What do you mean by moving the docker image into the let expression? Does this mean put the whole fetchurl call into a let above buildGoPackage?
