From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dstask: init at 0.18
Date: Fri, 29 May 2020 13:24:14 +0000
Message-ID: <87383.rc432479625@nixpkgs.nixlore.dev>
In-Reply-To: <87383.rc432036027@nixpkgs.nixlore.dev>
References: <87383@nixpkgs.nixlore.dev> <87383.rc432036027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87383#discussion_r432479625
X-GitHub-Login: timokau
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

So basically `ref` is just the fully-qualified commit hash of the tag `version`? It seems likely that someone will forget to update that in the future, especially since it will not lead to runtime breakage. If it is really necessary to encode that information, the `ref` definition should be close to `version` (as it already is) and there should be a comment that explains how `ref` should be updated when updating the package.

I generally don't see much point in duplicating this information though, since the version should convey the same information right? If we manually have to maintain that, it makes updates a little bit more cumbersome. More importantly, all updates will need to be done manually since our automatic update infrastructure (https://github.com/ryantm/nixpkgs-update) won't know about this.
