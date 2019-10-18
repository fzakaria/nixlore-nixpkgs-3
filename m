From: "happy-river" <happy-river@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Fri, 18 Oct 2019 15:36:15 +0000
Message-ID: <60788.rc336552284@nixpkgs.nixlore.dev>
In-Reply-To: <60788.patch.c33dcb16e525@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.patch.c33dcb16e525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r336552284
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +      fi
> +    done
> +
> +    rm -rf log
> +    ln -s /var/log/mastodon log
> +    ln -s /tmp tmp
> +  '';
> +  propagatedBuildInputs = [ imagemagick ffmpeg file ];

```suggestion
  propagatedBuildInputs = [ imagemagick ffmpeg file mastodon-gems.wrappedRuby ];
```
This makes the wrapped ruby executable available to `patchShebangs`.
