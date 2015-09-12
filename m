From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "nixos-rebuild switch" (seemingly) kills networking
Date: Sat, 12 Sep 2015 11:49:31 +0000
Message-ID: <9821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9821
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a thing that's happened numerous times. I'm logged into a remote system with ssh and run `nixos-rebuild switch` and my ssh session freezes, and I cannot reach the remote machine anymore.

Today I did a relatively small change (or so I thought):

```
$ sudo nixos-rebuild switch -Q
building Nix...
building the system configuration...
updating GRUB 2 menu...
activating the configuration...
setting up /etc...
reloading the following units: dbus.service
restarting the following units: polkit.service
the following new units were started: docker.service
$
```

At this point my session froze. I cannot reach the machine anymore. It's not only ssh that's gone, I cannot even ping the machine. What is going on?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9821
