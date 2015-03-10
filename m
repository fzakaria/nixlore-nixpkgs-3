From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Users can't run "nix-collect-garbage -d" any more
Date: Tue, 10 Mar 2015 12:17:54 +0000
Message-ID: <6244.c78042290@nixpkgs.nixlore.dev>
In-Reply-To: <6244@nixpkgs.nixlore.dev>
References: <6244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6244#issuecomment-78042290
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. I don't see that error in Nix 1.8 from `nixos-unstable`:

```
[simons@latitude:~]$ nix-collect-garbage -d
removing old generations of profile /nix/var/nix/profiles/default
error: opening lock file ‘/nix/var/nix/profiles/default.lock’: Permission denied
removing old generations of profile /nix/var/nix/profiles/per-user/root/channels
error: opening lock file ‘/nix/var/nix/profiles/per-user/root/channels.lock’: Permission denied
removing old generations of profile /nix/var/nix/profiles/per-user/root/profile
error: opening lock file ‘/nix/var/nix/profiles/per-user/root/profile.lock’: Permission denied
removing old generations of profile /nix/var/nix/profiles/per-user/simons/profile
removing old generations of profile /nix/var/nix/profiles/system
error: opening lock file ‘/nix/var/nix/profiles/system.lock’: Permission denied
finding garbage collector roots...
deleting garbage...
deleting ‘/nix/store/rrn0f1g0m51yk7plbmfnw7hmqxlz2sxr-python2.7-testtools-0.9.34.drv’
deleting ‘/nix/store/wlf92r42y8kp8q7nkahd2lyb8bykggcb-ecospat_1.1.tar.gz’
[...]
```
