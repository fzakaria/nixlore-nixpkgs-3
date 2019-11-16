From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: backoff on timeout in update.py
Date: Sat, 16 Nov 2019 14:25:18 +0000
Message-ID: <73499.rc347093683@nixpkgs.nixlore.dev>
In-Reply-To: <73499.patch.8c757f4dc93d@nixpkgs.nixlore.dev>
References: <73499@nixpkgs.nixlore.dev> <73499.patch.8c757f4dc93d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73499#discussion_r347093683
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -24,12 +24,59 @@
> [...]
>  
>  ROOT = Path(__file__).parent
>  
> +import time
> +from functools import wraps
> +
> +
> +def retry(ExceptionToCheck, tries=4, delay=3, backoff=2, logger=None):

Can you add type hints here as well?
