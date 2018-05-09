From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improving unixtools
Date: Wed, 09 May 2018 13:13:39 +0000
Message-ID: <40162.c387733954@nixpkgs.nixlore.dev>
In-Reply-To: <40162@nixpkgs.nixlore.dev>
References: <40162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40162#issuecomment-387733954
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not clear to me what you think you should happen if I write `man ps` on a future version of my system.

For context from my system:
```
/run/current-system/sw/bin/ps: symbolic link to /nix/store/awsi1h746ian2afdmrhpw8ajkn0gsavb-procps-3.3.12/bin/ps
```

Writing portable software is useful, but your method of achieving that goal is too agressive. If I would design this feature, there would be a NixOS module allowing one to specify ```encouragePortability = true;``` which would then mark the non-portable bits of a man page, but it would not display just the portable parts. 

Additionally, I think it would be more useful to port the non-portable features.

Introducing breakage is not acceptable. Trust me, if you build something that is better (like perhaps the nix single binary allvm thing might become), I will use it. Just removing features because *you* think that's best for everyone is not cool. Breakage means that somewhere someone is paying for it and all because you didn't want to properly introduce a new feature (which means keeping compatibility). There is a well established process for breaking compatibility, it's called introducing a newly named tool (see python2/python3).
