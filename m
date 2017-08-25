From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Users can't run "nix-collect-garbage -d" any more
Date: Fri, 25 Aug 2017 02:09:31 +0000
Message-ID: <6244.c324805092@nixpkgs.nixlore.dev>
In-Reply-To: <6244@nixpkgs.nixlore.dev>
References: <6244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6244#issuecomment-324805092
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a similar-looking issue today whereby user `xxx` trying to use `nix-env -i` would fail miserably with:
```
error: opening lock file ‘/nix/var/nix/profiles/per-user/yyy/profile.lock’: Permission denied
```

The reason, identified by `clever` on IRC, was that `~xxx/.nix-profile` was a symlink to `~yyy/.nix-profile`, after I tried to symlink some configuration files from user `yyy` to user `xxx`. The solution involved removing that symlink, logging out and logging back in, whereby NixOS somehow created back the correct symlink.
