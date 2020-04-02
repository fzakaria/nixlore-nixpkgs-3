From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Checked maintainers
Date: Thu, 02 Apr 2020 21:39:33 +0000
Message-ID: <82461.rc402611675@nixpkgs.nixlore.dev>
In-Reply-To: <82461.patch.f5795640620b@nixpkgs.nixlore.dev>
References: <82461@nixpkgs.nixlore.dev> <82461.patch.f5795640620b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82461#discussion_r402611675
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/maintainers.nix b/lib/tests/maintainers.nix
> @@ -0,0 +1,97 @@
> [...]
> +      }).config;
> +
> +      checkGithubId = lib.optional (checkedAttrs.github != null && checkedAttrs.githubId == null) ''
> +        echo ${lib.escapeShellArg (lib.showOption prefix)}': If `github` is specified, `githubId` must be too.'
> +        # Calling this too often would hit non-authenticated API limits, but this
> +        # shouldn't happen since such errors will get fixed rather quickly
> +        info=$(curl -sS https://api.github.com/users/${checkedAttrs.github})
> +        id=$(jq -r '.id' <<< "$info")

Since the `info` variable is unused I guess one could assign directly to `id` using some piping:
```suggestion
        id=$(curl -sS https://api.github.com/users/${checkedAttrs.github} | jq -r '.id')
```
