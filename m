From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: prefer fetchpatch unless git metadata is needed
Date: Tue, 15 Dec 2026 01:46:12 +0000
Message-ID: <602592.rc4923038289@nixpkgs.nixlore.dev>
In-Reply-To: <602592.patch.68e1884a7206@nixpkgs.nixlore.dev>
References: <602592@nixpkgs.nixlore.dev> <602592.patch.68e1884a7206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602592#discussion_r4923038289
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -623,26 +623,29 @@ For example: _"fix gcc14 build by adding missing include"_.
> [...]
> +      url = "https://github.com/boostorg/math/commit/7d482f6ebc356e6ec455ccb5f51a23971bf6ce5b.patch";
> +      hash = "sha256-aGvUuN7AMyPogXuDBDRCw3y3dw26zkawU0OpMGSuSx8=";
>      })
>    ];
>  }
>  ```
>  
> +Use `fetchpatch2` when a patch needs Git metadata that `fetchpatch` strips.

```suggestion
Use `fetchpatch2` when a patch needs Git metadata or binary hunks that `fetchpatch` strips.
```
#204320. feel free to workshop wording, but this might be worth a mention
