From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam's "Steam Play" feature does not work on NixOS
Date: Tue, 28 Aug 2018 18:58:02 +0000
Message-ID: <45492.c416701969@nixpkgs.nixlore.dev>
In-Reply-To: <45492@nixpkgs.nixlore.dev>
References: <45492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45492#issuecomment-416701969
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Wolfereign Steam installs itself to the user's home on first boot (`~/.local/share/Steam`) so the package version doesn't really matter.

Incidentally, I've found that Steam Play doesn't work at all unless I override with `steam.override { nativeOnly = true; }`.
