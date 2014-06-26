From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium: extensions can't create tray icons
Date: Thu, 26 Jun 2014 21:08:40 +0000
Message-ID: <3092.c47280376@nixpkgs.nixlore.dev>
In-Reply-To: <3092@nixpkgs.nixlore.dev>
References: <3092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3092#issuecomment-47280376
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libappindicator isn't getting loaded, and in fact it's missing entirely
from my system, and there's only one mention of it in nixpkgs, marking it
as a todo :smile:.

Where/how should I put that override? adding it as a config option doesn't
do anything and putting it in nixpkgs/config.nix verbatim fails.

On Thu, Jun 26, 2014 at 7:00 PM, aszlig notifications@github.com wrote:

> If you run strace -e trace=file -f chromium, does it try to load
> libappindicator? And if not, does it work when you use something like:
> 
> chromium.override { gnomeSupport = true; }
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/3092#issuecomment-47251553.
