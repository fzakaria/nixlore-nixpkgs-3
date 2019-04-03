From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam crashes if "Remember Password" is checked
Date: Wed, 03 Apr 2019 11:27:51 +0000
Message-ID: <34844.c479449364@nixpkgs.nixlore.dev>
In-Reply-To: <34844@nixpkgs.nixlore.dev>
References: <34844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34844#issuecomment-479449364
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for being unresponsive...

Ok, so, for the record, to reproduce this, I had to put the following in a nixpkgs overlay:
```nix
steam = super.steam.override {
  nativeOnly = true;
};
```

That triggered a warning that the package is broken, so I also had to `allowBroken = true` in nixpkgs.config.

It proceeded to build fine. After several start-close cycles, steam seems to be starting without apparent issues. Or rather, the same issues as regular steam, that being in this case Borderlands 2 is broken again... but I'll probably save that for a merge request :/

Has there been any change to this package that might have fixed this? I kind of lost track a few months ago. In any case, unless there is some other blocker I'm unaware of, the broken flag seems unwarranted now? There probably is :)

In any case, this particular issue seems fixed. Again, I'm sorry for the delay!
