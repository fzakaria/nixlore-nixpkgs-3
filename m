From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: wait for udev to settle before starting networkd
Date: Mon, 23 Apr 2018 07:25:37 +0000
Message-ID: <39340.c383479799@nixpkgs.nixlore.dev>
In-Reply-To: <39340@nixpkgs.nixlore.dev>
References: <39340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39340#issuecomment-383479799
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We would need udev rules from here:

```
$ find $buildInputs | grep 80-net-setup-link.rules
/nix/store/64xpvhqlvvl9vvvvbih0b767lfpbg74y-systemd-238/lib/udev/rules.d/80-net-setup-link.rules
```
- I made this in pull request: https://github.com/NixOS/nixpkgs/pull/33617

and also this pull request, which was reverted: https://github.com/NixOS/nixpkgs/pull/29768

Back then I made the mistake merging/reverting both features independently.
 However the combination of both should make renaming interfaces to work properly
