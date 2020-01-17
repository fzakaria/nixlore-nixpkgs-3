From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notion: 3-2017050501 -> 3-2019050101
Date: Fri, 17 Jan 2020 12:16:33 +0000
Message-ID: <77855.rc367908014@nixpkgs.nixlore.dev>
In-Reply-To: <77855.patch.87394750e469@nixpkgs.nixlore.dev>
References: <77855@nixpkgs.nixlore.dev> <77855.patch.87394750e469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77855#discussion_r367908014
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/notion/default.nix b/pkgs/applications/window-managers/notion/default.nix
> @@ -1,45 +1,47 @@
> [...]
> -  meta = with stdenv.lib; {
> -    description = "Tiling tabbed window manager, follow-on to the ion window manager";
> -    homepage = http://notion.sourceforge.net;
> -    platforms = platforms.linux;
> -    license   = licenses.notion_lgpl;
> -    maintainers = with maintainers; [jfb];
> -  };
> +  version = "2020-01-07";

It seems kind of weird to update this package from a released upstream tag to a timestamped git snapshot of the next (as of yet unreleased) major version introducing significant changes (https://notionwm.net/migration.html).

Thanks for not using the same version format, that does make it less confusing.

I'm not opposed to it, but my impression was that Nix prefers packaging released tags.
