From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] VimPlugins: update redirected repos
Date: Mon, 23 Mar 2020 19:26:38 +0000
Message-ID: <83119.rc396701612@nixpkgs.nixlore.dev>
In-Reply-To: <83119.patch.25fea4538e47@nixpkgs.nixlore.dev>
References: <83119@nixpkgs.nixlore.dev> <83119.patch.25fea4538e47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83119#discussion_r396701612
X-GitHub-Login: timokau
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

This seems surprising to me. Why do we want the first two parts of the URL? I would assume we need the last two parts instead:

```
github.com/owner/repo
```

-> First two would be `github.com` as the owner and `owner` as the repo.

Am I missing something?
