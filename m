From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] VimPlugins: update redirected repos
Date: Tue, 24 Mar 2020 16:17:48 +0000
Message-ID: <83119.rc397282054@nixpkgs.nixlore.dev>
In-Reply-To: <83119.rc396702881@nixpkgs.nixlore.dev>
References: <83119@nixpkgs.nixlore.dev> <83119.rc396702881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83119#discussion_r397282054
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -111,6 +118,22 @@ def latest_commit(self) -> Tuple[str, datetime]:
> [...]
> +    def check_for_redirect(self, url: str, req: http.client.HTTPResponse):
> +        response_url = req.geturl()
> +        if url != response_url:
> +            new_owner, new_name = (
> +                urllib.parse.urlsplit(response_url).path.strip("/").split("/")[:2]
> +            )
> +            end_line = f" as {self.alias}\n" if self.alias else "\n"
> +            plugin_line = "{owner}/{name}" + end_line

Yes, I definitely prefer explicit comparisons. "Truthiness" seems to directly contradict the python ethos of explicitness. It reduces readability, especially for people not familiar with python ("truthiness" differs between languages).
