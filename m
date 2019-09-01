From: "happy-river" <happy-river@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Sun, 01 Sep 2019 16:20:47 +0000
Message-ID: <60788.rc319766309@nixpkgs.nixlore.dev>
In-Reply-To: <60788.patch.c33dcb16e525@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.patch.c33dcb16e525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r319766309
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +      ln -s ${mastodon-gems}/bin/$b bin/$b
> +    done
> +
> +    rm -rf log
> +    ln -s /var/log/mastodon log
> +    ln -s /tmp tmp
> +  '';
> +

```suggestion
  propagatedBuildInputs = [ imagemagick ffmpeg file ];
```
`imagemagick` and `ffmpeg` are required by the streaming service.  If `file` is not present, Mastodon's test suite produces many failures.  Mastodon's test suite is also far from comprehensive so it might be prudent to include all the dependencies listed below the comment "Install Mastodon runtime deps" in their `Dockerfile`.
