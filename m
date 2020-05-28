From: "naggie" <naggie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dstask: init at 0.18
Date: Thu, 28 May 2020 20:14:35 +0000
Message-ID: <87383.rc432097657@nixpkgs.nixlore.dev>
In-Reply-To: <87383.rc432036027@nixpkgs.nixlore.dev>
References: <87383@nixpkgs.nixlore.dev> <87383.rc432036027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87383#discussion_r432097657
X-GitHub-Login: naggie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dstask/default.nix b/pkgs/applications/misc/dstask/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "16z5zlfj955pzsj0l58835slvpchdaq2vbyx2fjzi6y9xn1z2nd1";
> +  };
> +
> +  vendorSha256 = null;
> +
> +  buildFlagsArray = [ ''-ldflags=-w -s
> +    -X "github.com/naggie/dstask.VERSION=v${version}"
> +    -X "github.com/naggie/dstask.GIT_COMMIT=${rev}"

The ldflags reduce the executable size by stripping some debug stuff.

The variables are set so that the output of `dstask version` shows the git ref and the release version from github.
