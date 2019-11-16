From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: backoff on timeout in update.py
Date: Sat, 16 Nov 2019 14:28:18 +0000
Message-ID: <73499.rc347093789@nixpkgs.nixlore.dev>
In-Reply-To: <73499.patch.8c757f4dc93d@nixpkgs.nixlore.dev>
References: <73499@nixpkgs.nixlore.dev> <73499.patch.8c757f4dc93d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73499#discussion_r347093789
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -24,12 +24,59 @@
> [...]
> +    :param tries: number of times to try (not retry) before giving up
> +    :type tries: int
> +    :param delay: initial delay between retries in seconds
> +    :type delay: int
> +    :param backoff: backoff multiplier e.g. value of 2 will double the delay
> +        each retry
> +    :type backoff: int
> +    :param logger: logger to use. If None, print

The logger is unused and can be removed.
