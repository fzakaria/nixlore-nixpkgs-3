From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dstask: init at 0.18
Date: Fri, 29 May 2020 20:24:35 +0000
Message-ID: <87383.rc432717940@nixpkgs.nixlore.dev>
In-Reply-To: <87383.patch.036eb89f1658@nixpkgs.nixlore.dev>
References: <87383@nixpkgs.nixlore.dev> <87383.patch.036eb89f1658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87383#discussion_r432717940
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dstask/default.nix b/pkgs/applications/misc/dstask/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  # The ldflags reduce the executable size by stripping some debug stuff.
> +  # The other variables are set so that the output of dstask version shows the
> +  # git ref and the release version from github.
> +  # Ref <https://github.com/NixOS/nixpkgs/pull/87383#discussion_r432097657>
> +  buildFlagsArray = [ ''
> +    -ldflags=-w -s
> +    -X "github.com/naggie/dstask.VERSION=v${version}"
> +    -X "github.com/naggie/dstask.GIT_COMMIT=${rev}"

How about this:

```suggestion
    -X "github.com/naggie/dstask.VERSION=${version}"
    -X "github.com/naggie/dstask.GIT_COMMIT=v${version}"
```

I don't see why there should be a `v` prefix for the version. At the same time, `v${version}` is the name of the tag and therefore a valid specifier of a git commit.
