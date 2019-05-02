From: "mredaelli" <mredaelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Some python libraries, mostly scrapying-related
Date: Thu, 02 May 2019 19:58:55 +0000
Message-ID: <60775.rc280573675@nixpkgs.nixlore.dev>
In-Reply-To: <60775.rc280498445@nixpkgs.nixlore.dev>
References: <60775@nixpkgs.nixlore.dev> <60775.rc280498445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60775#discussion_r280573675
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scrapinghub/default.nix b/pkgs/development/python-modules/scrapinghub/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  propagatedBuildInputs = [ requests retrying six ];
> +
> +  # Prevent unicode decoding error in setup.py
> +  buildInputs = [ glibcLocales ];
> +  LC_ALL = "en_US.UTF-8";
> +
> +  # Tests are network-based
> +  doCheck = false;

Not sure, but this is not the scraping library. Rather, the library that manages the crawlers running in their cloud environment, like aws-cli, I'd say.
Anyway, I see lots of messages like this in the tests:
```
pool_timeout = None, release_conn = False, chunked = False, body_pos = None
response_kw = {'decode_content': False, 'preload_content': False}, conn = None
release_this_conn = True, err = None, clean_exit = False
timeout_obj = <urllib3.util.timeout.Timeout object at 0x7ffff537ab00>
is_new_proxy_conn = False
```
