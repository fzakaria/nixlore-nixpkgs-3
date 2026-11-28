From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: Improve meta.position accuracy
Date: Sat, 28 Nov 2026 13:30:10 +0000
Message-ID: <594068.rc4727204796@nixpkgs.nixlore.dev>
In-Reply-To: <594068.patch.ff001b7dbf2a@nixpkgs.nixlore.dev>
References: <594068@nixpkgs.nixlore.dev> <594068.patch.ff001b7dbf2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594068#discussion_r4727204796
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128133010.5Yr1gWQLDtAqrUTBBHQaxHecd0kYTuZUhx4JYaiJn4E@z>

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4549,12 +4549,15 @@ with pkgs;
> [...]
>              inherit extraConfig;
>              unwrappedCC = cc.cc;
>            };
> -        }
> +        }).overrideAttrs
> +          (old: {
> +            meta.maintainers = ccache.meta.maintainers;
> +          })

```suggestion
          (old: {
            meta = old.meta or { } // ccache.meta;
          })
```

Or if you intended to overwrite only `maintainers`:

```suggestion
          (old: {
            meta = old.meta or { } // {
              inherit (ccache.meta) maintainers;
            };
          })
```
