From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: make configurable, can whitelist applications
Date: Sat, 01 Dec 2018 00:53:38 +0000
Message-ID: <45306.c443383440@nixpkgs.nixlore.dev>
In-Reply-To: <45306@nixpkgs.nixlore.dev>
References: <45306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45306#issuecomment-443383440
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I'm ok with this, though it's rather unfortunate that I wrote this without awareness of `lib.generators.toINI`.
That would have made this much simpler.
If any maintainer feels like making that change feel free to push it.

@michaelpj 
> Note that in recent versions they've dropped the agent requirement for "system" apps, so we can potentially drop that whole annoyance and just go back to modifying the config file.

I think that means there's no usecase for `enableDemoAgent` or  `extraWhitelistedAgents`, and the hacks for redshift can be dropped and replaced with
```
services.geoclue2.appConfig."redshift" = {
  isAllowed = true;
  isSystem = true;
};
```
I think...
