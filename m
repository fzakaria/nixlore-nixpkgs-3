From: "stianlagstad" <stianlagstad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dstask: init at 0.18
Date: Fri, 29 May 2020 20:13:41 +0000
Message-ID: <87383.rc432713424@nixpkgs.nixlore.dev>
In-Reply-To: <87383.rc432036027@nixpkgs.nixlore.dev>
References: <87383@nixpkgs.nixlore.dev> <87383.rc432036027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87383#discussion_r432713424
X-GitHub-Login: stianlagstad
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

It would be very nice if the package could be automatically updated with [nixpkgs-update](https://github.com/ryantm/nixpkgs-update)! What do you think, @naggie? Would [this code](https://github.com/naggie/dstask/blob/2921be9d9c300d963b79f0d4ceb7795c396aa8d4/cmd/dstask.go#L333) crash if we didn't supply the `GIT_COMMIT` build flag?
