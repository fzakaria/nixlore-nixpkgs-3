From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: backoff on timeout in update.py
Date: Sat, 16 Nov 2019 14:26:27 +0000
Message-ID: <73499.rc347093720@nixpkgs.nixlore.dev>
In-Reply-To: <73499.patch.8c757f4dc93d@nixpkgs.nixlore.dev>
References: <73499@nixpkgs.nixlore.dev> <73499.patch.8c757f4dc93d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73499#discussion_r347093720
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -24,12 +24,59 @@
> [...]
> +    :type backoff: int
> +    :param logger: logger to use. If None, print
> +    :type logger: logging.Logger instance
> +    """
> +    def deco_retry(f):
> +
> +        @wraps(f)
> +        def f_retry(*args, **kwargs):

```suggestion
        def f_retry(*args: Any, **kwargs: Any) -> Any:
```
