From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Users can't run "nix-collect-garbage -d" any more
Date: Mon, 09 Feb 2015 08:06:52 +0000
Message-ID: <6244.c73470627@nixpkgs.nixlore.dev>
In-Reply-To: <6244@nixpkgs.nixlore.dev>
References: <6244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6244#issuecomment-73470627
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington, I don't think so, I believe the system is set up properly. I guess what puzzles me is that the command aborts after the error. When I run the same command on a different machine (some version of NixOS), I get this:

```
[simons@work:~]$ nix-collect-garbage -d
removing old generations of profile /nix/var/nix/profiles/per-user/root/channels
error: opening lock file ‘/nix/var/nix/profiles/per-user/root/channels.lock’: Permission denied
removing old generations of profile /nix/var/nix/profiles/per-user/root/profile
error: opening lock file ‘/nix/var/nix/profiles/per-user/root/profile.lock’: Permission denied
removing old generations of profile /nix/var/nix/profiles/per-user/simons/profile
removing generation 7
removing generation 8
removing generation 9
removing generation 10
removing generation 11
removing generation 12
removing generation 13
removing generation 14
removing generation 15
removing old generations of profile /nix/var/nix/profiles/system
error: opening lock file ‘/nix/var/nix/profiles/system.lock’: Permission denied
finding garbage collector roots...
removing stale link from ‘/nix/var/nix/gcroots/auto/5ms46abnr1kj79x2dvx159df44w6xdz3’ to ‘/run/user/0/nix-build.6QJlu8/derivation’
removing stale link from ‘/nix/var/nix/gcroots/auto/lz3cajjnh63c21ga05mql0yywnp08fh1’ to ‘/run/user/1000/nix-build.vWnbGF/derivation’
removing stale link from ‘/nix/var/nix/gcroots/auto/wg7yhh6lrrdkbxcr14s421jdap1i5773’ to ‘/run/user/1000/nix-prefetch-url.Ua7BjZ/urls’
deleting garbage...
```

In other words, it's perfectly normal for the process to get that `permission denied` response, but its un-normal for it to abort the entire garbage collection process because of that.
