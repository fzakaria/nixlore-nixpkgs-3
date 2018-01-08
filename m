From: "other-mickk" <other-mickk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial: don't propagate frameworks
Date: Mon, 08 Jan 2018 18:42:33 +0000
Message-ID: <33153.c356055910@nixpkgs.nixlore.dev>
In-Reply-To: <33153@nixpkgs.nixlore.dev>
References: <33153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33153#issuecomment-356055910
X-GitHub-Login: other-mickk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this have introduced the following double quoting in the Mercurial wrapper:

```bash
$ less $(command -v hg)                 
#! /nix/store/65l6hr8snf4v823f974k97jc65i7bhvf-bash-4.4-p12/bin/bash -e
export TK_LIBRARY='"/nix/store/gwzzcr61sk5arbi9vzh2c3pnz4k2z930-tk-8.6.6/lib/tk8.6"'
export HG='"/nix/store/6ji054br1di9iwm4md73gr8p12lvp60y-mercurial-4.3.2/bin/hg"'
export PATH='"/nix/store/gwzzcr61sk5arbi9vzh2c3pnz4k2z930-tk-8.6.6/bin"'${PATH:+':'}$PATH
exec -a "$0" "/nix/store/6ji054br1di9iwm4md73gr8p12lvp60y-mercurial-4.3.2/bin/.hg-wrapped"  "${extraFlagsArray[@]}" "$@"
```

Note the `export HG='"…"'` pattern of double quoting. This makes the variables point at the wrong things—I ran into this because my editor script for committing uses `"$HG"`.

Out of curiosity I ran a search for e.g. `^export\s+\w+='"` (as well as one for `""`) in my store and there’s actually quite a couple of hits. Is there an outstanding issue for this?
