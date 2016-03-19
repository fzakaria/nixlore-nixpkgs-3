From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: nixos-assimilate: Turn currently running system into NixOS
Date: Sat, 19 Mar 2016 14:00:33 +0000
Message-ID: <2079.c198708345@nixpkgs.nixlore.dev>
In-Reply-To: <2079@nixpkgs.nixlore.dev>
References: <2079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2079#issuecomment-198708345
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having `nixos-in-place` isn't really duplicate work, because it's working with the existing filesystem IIUC, while `nixos-assimilate` goal is to do repartitioning on the fly.

As for the published work, I'm currently focusing on `nixpart` and trying to rebase the nixpart branch on top of current master with the new upstream version(s). Unfortunately there are a few obstacles with the tests of `blivet` and `libblockdev`, because apparently it seems that not even the upstream project runs its own test suite :-/

I'll try to get the `nixpart` branch in nixpkgs finished over the next two weeks, so we should at least have the necessary dependencies ready to go with `nixpart`. The reason why I didn't yet push the new version of `nixpart` is that `blivet`s API was constantly changing at the time I started to work on it, so it's currently a bunch of experiments (part of those I have shown at the talk).
