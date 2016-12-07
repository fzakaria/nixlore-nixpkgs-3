From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update to docker 1.13.x
Date: Wed, 07 Dec 2016 10:31:57 +0000
Message-ID: <20656.rc91265397@nixpkgs.nixlore.dev>
In-Reply-To: <20656.rc91108934@nixpkgs.nixlore.dev>
References: <20656@nixpkgs.nixlore.dev> <20656.rc91108934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20656#discussion_r91265397
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -11,15 +11,50 @@ with lib;
> [...]
> +    src = fetchFromGitHub {
> +      owner = "krallin";
> +      repo = "tini";
> +      rev = "949e6facb77383876aeff8a6944dde66b3089574";
> +      sha256 = "0zj4kdis1vvc6dwn4gplqna0bs7v6d1y2zc8v80s3zi018inhznw";
> +    };
> +
> +    patchPhase = ''

In `tini` the `cmake` file is patch to remove `static` from it. But in the case of docker, `tini` (`docker-init` in the end) have to be static. This is to override the `patchPhase` — wasn't sure it was the right move to it though.
