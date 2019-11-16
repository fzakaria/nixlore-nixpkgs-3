From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: backoff on timeout in update.py
Date: Sat, 16 Nov 2019 15:18:01 +0000
Message-ID: <73499.rc347095395@nixpkgs.nixlore.dev>
In-Reply-To: <73499.rc347093683@nixpkgs.nixlore.dev>
References: <73499@nixpkgs.nixlore.dev> <73499.rc347093683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73499#discussion_r347095395
X-GitHub-Login: timokau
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

Unfortunately `Exception` didn't work, maybe python special cases that? mypy complained:

```
update.py:58: error: Exception type must be derived from BaseException
update.py:81: error: Argument 1 to "retry" has incompatible type "Type[URLError]"; expected "Exception"
update.py:94: error: Argument 1 to "retry" has incompatible type "Type[URLError]"; expected "Exception"
```

So I used "Any" instead (which also respects that you could theoretically pass in a tuple of Exceptions).
