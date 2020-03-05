From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FOSS music trackers packaging effort
Date: Thu, 05 Mar 2020 11:42:55 +0000
Message-ID: <81815.c595187596@nixpkgs.nixlore.dev>
In-Reply-To: <81815@nixpkgs.nixlore.dev>
References: <81815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81815#issuecomment-595187596
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - [ ] `bambootracker`

I have been sitting on a derivation for BambooTracker since the big Qt infrastructure awhile ago, been meaning to open a PR for it once the ever-approaching 0.4 release is out. I can open a PR for the current state later today, you can give it a look if you want.

> - [ ] `0cc-famitracker`

FT and any fork thereof is Windows-only, though some forks improve Wine support by alot. I don't think packaging Wine-based applications is something we do in nixpkgs.
In any case, you should give [j0CC-FamiTracker](https://github.com/jimbo1qaz/j0CC-FamiTracker) a look instead for your personal use.

> - [ ] `schismtracker` - was already in nixpkgs, needs a .desktop file

I still have an update PR outstanding for schismtracker, can look into adding a .desktop file while I'm at it. https://github.com/NixOS/nixpkgs/pull/76725

Something that's missing from your list would be [CheeseCutter](https://github.com/theyamo/CheeseCutter), which is stuck waiting for GDC to get packaged (https://github.com/NixOS/nixpkgs/pull/69144 needs to get merged first) - I tried building it with the other Dlang compilers already in nixpkgs but it relies on GDC's support of legacy syntax to compile.
