From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: chrome remote desktop
Date: Tue, 23 Jan 2024 19:12:28 +0000
Message-ID: <34084.c1906752773@nixpkgs.nixlore.dev>
In-Reply-To: <34084@nixpkgs.nixlore.dev>
References: <34084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34084#issuecomment-1906752773
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened a new PR to try to package `chrome-remote-desktop` in NixOS and would like some help: https://github.com/NixOS/nixpkgs/pull/283285.

The issue of hash changing was solved by using the stable URL for each version I got from [AUR](https://aur.archlinux.org/packages/chrome-remote-desktop). I am not sure where the AUR maintainer are getting those URLs and I think this may be out-of-date, but it is better than having a hash that is always changing and we can at least track the versions.

However, I can't get it to work. The main issue right now is that I can't generate the host configuration file (in `~/.config/chrome-remote-desktop/host#<hash>.json`). I would like some help here, so I opened the PR in draft.
