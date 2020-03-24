From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] VimPlugins: update redirected repos
Date: Tue, 24 Mar 2020 16:20:44 +0000
Message-ID: <83119.rc397284395@nixpkgs.nixlore.dev>
In-Reply-To: <83119.rc396703634@nixpkgs.nixlore.dev>
References: <83119@nixpkgs.nixlore.dev> <83119.rc396703634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83119#discussion_r397284395
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -111,6 +118,22 @@ def latest_commit(self) -> Tuple[str, datetime]:
> [...]
> +        if url != response_url:
> +            new_owner, new_name = (
> +                urllib.parse.urlsplit(response_url).path.strip("/").split("/")[:2]
> +            )
> +            end_line = f" as {self.alias}\n" if self.alias else "\n"
> +            plugin_line = "{owner}/{name}" + end_line
> +
> +            old_plugin = plugin_line.format(owner=self.owner, name=self.name)

> I pushed a commit to normalize whitespace to deal with this particular issue.

Why didn't you go for the complete rewrite? Seems more robust, easier and you get a sorted result "for free".

> I recognize that this is still a bit flimsy but I would think it acceptable for a helper script, the results of which will be manually reviewed.

I'd be careful with the "manual review" statement. These big automated PRs tend to be skimmed for malicious intent, but details tend to be skipped. At least that's how I do it. They are simply too big and too repetitive for detailed review.
