From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] VimPlugins: update redirected repos
Date: Mon, 23 Mar 2020 20:35:03 +0000
Message-ID: <83119.rc396740036@nixpkgs.nixlore.dev>
In-Reply-To: <83119.rc396701612@nixpkgs.nixlore.dev>
References: <83119@nixpkgs.nixlore.dev> <83119.rc396701612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83119#discussion_r396740036
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -111,6 +118,22 @@ def latest_commit(self) -> Tuple[str, datetime]:
>              updated = datetime.strptime(updated_tag.text, "%Y-%m-%dT%H:%M:%SZ")
>              return Path(str(url.path)).name, updated
>  
> +    def check_for_redirect(self, url: str, req: http.client.HTTPResponse):
> +        response_url = req.geturl()
> +        if url != response_url:
> +            new_owner, new_name = (
> +                urllib.parse.urlsplit(response_url).path.strip("/").split("/")[:2]

https://docs.python.org/3/library/urllib.parse.html#module-urllib.parse

github.com is the `netloc` in this scenario and we're only looking at the `path`.
