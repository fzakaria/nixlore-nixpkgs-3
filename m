From: "ObserverOfTime" <ObserverOfTime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterdiscordctl: init at 1.7.0
Date: Tue, 02 Jun 2020 08:22:15 +0000
Message-ID: <86943.c637376032@nixpkgs.nixlore.dev>
In-Reply-To: <86943@nixpkgs.nixlore.dev>
References: <86943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86943#issuecomment-637376032
X-GitHub-Login: ObserverOfTime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made an attempt over at bb010g/betterdiscordctl#67.

If it's merged, `patchPhase` can be replaced with:
```
substituteInPlace betterdiscordctl --replace "^DISABLE_UPGRADE=$" "DISABLE_UPGRADE=yes"
substituteInPlace betterdiscordctl --replace "^nix=$" "nix=yes"
```
(Assuming regular expressions are supported.)

Also, the version should be changed to `1.7.1` and the branch derivation won't be needed.
