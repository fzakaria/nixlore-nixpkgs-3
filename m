From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resolvconf.conf: Remove forced NSCD service restart
Date: Thu, 04 Oct 2018 01:30:07 +0000
Message-ID: <42569.c426856066@nixpkgs.nixlore.dev>
In-Reply-To: <42569@nixpkgs.nixlore.dev>
References: <42569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42569#issuecomment-426856066
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While making that commit, I also noticed that https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/system/nscd.nix#L61 seems to be trying to cause `nscd` to restart when `/etc/hosts` (and a few others) changes.  But the unit file ends up with paths into the store, which of course will never change, so it has no effect:

```
$ systemctl cat nscd | grep -i restart-trigger
X-Restart-Triggers=/nix/store/lx2s0ama9994yiv1430yizk7s9fn5k4a-etc-hosts /nix/store/8danxnnq8h86csp8f7fflzllxwpp4a6h-etc-nsswitch.conf /nix/store/x1sg9m5hmy59jb1njgaaj2qqmggcvjwm-etc-nscd.conf
```
