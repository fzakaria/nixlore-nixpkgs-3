From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Setup hook to make Exec= paths absolute in desktop files
Date: Sun, 15 Dec 2019 00:33:28 +0000
Message-ID: <68035.c565765814@nixpkgs.nixlore.dev>
In-Reply-To: <68035@nixpkgs.nixlore.dev>
References: <68035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68035#issuecomment-565765814
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien It's a nice trick for compatibility with programs that copy things into local dirs.
I don't have any real problems with it, it's just if the hook's use proliferates this will be a known convention in NixOS. Would this be done to desktop files that already have an absolute path? For example, there's projects that use meson to get absolute paths in the desktop file, so they will already be hardcoded in the nix store. But unknown to us, it will break for these menus that copy desktop items.

I don't expect to apply this treewide, just to work nicely in a case like that. Don't want to push the label on this PR.
