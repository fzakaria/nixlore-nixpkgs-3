From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium: extensions can't create tray icons
Date: Thu, 26 Jun 2014 17:00:21 +0000
Message-ID: <3092.c47251553@nixpkgs.nixlore.dev>
In-Reply-To: <3092@nixpkgs.nixlore.dev>
References: <3092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3092#issuecomment-47251553
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you run `strace -e trace=file -f chromium`, does it try to load libappindicator? And if not, does it work when you use something like:

``` nix
chromium.override { gnomeSupport = true; }
```
