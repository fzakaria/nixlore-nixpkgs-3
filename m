From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Setup hook to make Exec= paths absolute in desktop files
Date: Sun, 24 Oct 2021 09:37:46 +0000
Message-ID: <68035.c950292530@nixpkgs.nixlore.dev>
In-Reply-To: <68035@nixpkgs.nixlore.dev>
References: <68035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68035#issuecomment-950292530
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I remember correctly, the point is that some programs like the menu editor of some DE copy .desktop files in, say, ~/.something. If they contain an absolute path, the gc can remove the corresponding paths and break the custom menu entries. So whether absolute paths in desktop files is a good idea does not depend on what desktop file, but rather on what software uses it. So making the absolutification of paths optional does not seem like a good solution to me.

A few options we have:
- do nothing. Pro: easy Con: somewhat impure
- absolute paths: Pro: more pure, Con: breaks menu editors and probably more
- patch menu editors to strip store paths when copying desktop files: more work, but cleaner imo
- https://github.com/NixOS/nixpkgs/pull/68035#issuecomment-565744141 Con: when I tried, some software was not handling the escape sequences correctly. And honestly, it's ugly ;)
- use absolute paths everywhere, but when building the system-profile and collecting the .desktop files to put in /run/current-system/sw/share/applications/, replace the store path by /run/current-system/sw/bin or even just the executable name: maybe a good middle ground. Fixes menu editors on NixOS for apps installed with configuration.nix (and possibly home-manager), but not with nix-env.

What do you think ?
