From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-optimise.timer empty
Date: Tue, 18 Oct 2016 15:55:28 +0000
Message-ID: <19610.c254552951@nixpkgs.nixlore.dev>
In-Reply-To: <19610@nixpkgs.nixlore.dev>
References: <19610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19610#issuecomment-254552951
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling `nix.optimise.automatic` seems to work.
Why does this option not show up at https://nixos.org/nixos/manual/options.html ?

And is this the timer we expect? Does Unit not have to be filled in?

```
zsh 322 # systemctl cat nix-optimise.timer             
# /nix/store/28fgr06z1pp1kyirqfc65p1vz058lna0-unit-nix-optimise.timer/nix-optimise.timer
[Unit]

[Timer]
OnCalendar=18:00
```

(Note that I changed `nix.optimise.dates` to `[ "18:00" ]`)
