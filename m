From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-surgeon: init at 0.1.17
Date: Sat, 12 Dec 2026 17:21:28 +0000
Message-ID: <528046.rc4899656545@nixpkgs.nixlore.dev>
In-Reply-To: <528046.patch.776b2ec5240e@nixpkgs.nixlore.dev>
References: <528046@nixpkgs.nixlore.dev> <528046.patch.776b2ec5240e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528046#discussion_r4899656545
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212172128.2oCgrvrMm0hFntcTlF_Tknnks3V7QjJBSSX1rqFm6k4@z>

> diff --git a/pkgs/by-name/gi/git-surgeon/package.nix b/pkgs/by-name/gi/git-surgeon/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    ]))
> +  ];
> +
> +  doInstallCheck = true;
> +
> +  postInstallCheck = ''
> +    # The tests assume Git initializes repositories with a main branch.
> +    export GIT_CONFIG_GLOBAL=$(mktemp)

Nit; not blocking, and with my apologies for not spotting this first time around: this construction means that if `mktemp` fails, it won't be immediately spotted, and instead we'll get some confusing errors later. This is [ShellCheck SC2155](https://www.shellcheck.net/wiki/SC2155).


```suggestion
    GIT_CONFIG_GLOBAL=$(mktemp)
    export GIT_CONFIG_GLOBAL
```
