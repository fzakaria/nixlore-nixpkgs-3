From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux (and possibly others): missing man-pages when installed via nix-shell
Date: Mon, 08 May 2017 11:19:42 +0000
Message-ID: <25483.c299840673@nixpkgs.nixlore.dev>
In-Reply-To: <25483@nixpkgs.nixlore.dev>
References: <25483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25483#issuecomment-299840673
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As pointed out by @danbst they're in a separate attribute that you would have to include.
In a pure environment that would be
```
$ nix-shell -p tmux tmux.man man less --pure
```
