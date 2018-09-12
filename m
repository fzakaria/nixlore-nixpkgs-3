From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] default.nix: More thoroughly explain the macOS upgrade process
Date: Wed, 12 Sep 2018 21:57:23 +0000
Message-ID: <46207.c420811472@nixpkgs.nixlore.dev>
In-Reply-To: <46207@nixpkgs.nixlore.dev>
References: <46207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46207#issuecomment-420811472
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into a kind of similar problem today.

A coworker followed https://nixos.org/nix/manual/#ch-upgrading-nix to upgrade, but ended up actually downgrading from 2.0 to 1.11.6 due to the channel. I had to either perform an intermediate upgrade or grep for `*fallback*` and run something like this to recover because the current message was useless.

```
find /nix/var/nix/profiles -name '*fallback*.nix'
sudo -i NIX_SSL_CERT_FILE=$NIX_SSL_CERT_FILE nix-env -i /nix/store/lc3ymlix73kaad5srjdgaxp9ngr1sg6g-nix-2.1.1
sudo launchctl remove org.nixos.nix-daemon
sudo launchctl load /Library/LaunchDaemons/org.nixos.nix-daemon.plist
```

NOTE: `nix upgrade-nix` fixes this, but had a bug in 2.0 making this whole situation kind of awkward.
