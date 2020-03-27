From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] VimPlugins: update redirected repos
Date: Fri, 27 Mar 2020 17:47:33 +0000
Message-ID: <83119.rc399438946@nixpkgs.nixlore.dev>
In-Reply-To: <83119.rc396703634@nixpkgs.nixlore.dev>
References: <83119@nixpkgs.nixlore.dev> <83119.rc396703634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83119#discussion_r399438946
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

Its not *quite* what I had in mind. Now that we rewrite the file every time, there's not really a need to take the old file into consideration at all in `rewrite_input`. We could just re-generate an `plugin-names` file from scratch / from the data that was originally parsed. There would be no need to replace individual lines and worry about whitespace.

That's just a nitpick though, no reason to hold this off any longer.
