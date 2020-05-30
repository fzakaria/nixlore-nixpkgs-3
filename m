From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dstask: init at 0.18
Date: Sat, 30 May 2020 09:56:48 +0000
Message-ID: <87383.rc432828124@nixpkgs.nixlore.dev>
In-Reply-To: <87383.rc432717940@nixpkgs.nixlore.dev>
References: <87383@nixpkgs.nixlore.dev> <87383.rc432717940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87383#discussion_r432828124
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

@naggie it sound like you may be reading the diff the wrong way around. Previously it would have output

```
Version: v0.18
Git commit: d687a0f9aec634a808cfa0df4aecb06ab4f57732
```

but now it should be

```
Version: 0.18
Git commit: v0.18
```

The reasoning behind this is that we would like to avoid having to manually set the fully-qualified git revision of the release in our expression. That would be cumbersome and our automated tooling wouldn't update that. At the same time, since the version is tagged `v0.18` is also a valid reference to the git revision.

We've dropped the `v` prefix from `Version` since `0.18` is the version number while `v0.18` is the name of the tag.

Is that fine by you?
