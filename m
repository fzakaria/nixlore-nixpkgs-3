From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages dependency resolution is broken
Date: Mon, 07 Mar 2016 10:22:13 +0000
Message-ID: <12962.c193194878@nixpkgs.nixlore.dev>
In-Reply-To: <12962@nixpkgs.nixlore.dev>
References: <12962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12962#issuecomment-193194878
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is definitely a bug in Nixpkgs. The dependencies from `melpaPackages.magit` are _not_ resolved within that package set.

I've removed `magit-popup` from `pkgs/top-level/emacs-packages.nix`, and now Nix tries to build

```
  /nix/store/0ngdhl7g9wfna83dgl1qgq3dfwkd1i2j-emacs-with-editor-2.5.0.drv
  /nix/store/f5x95najzw4c5rlifa8r99z4rizv5nsg-emacs-git-commit-2.5.0.drv
  /nix/store/rc251qhqhk5s2ihsix659bmvmavg3i00-emacs-magit-popup-2.5.0.drv
  /nix/store/6lrz5glnd1q8d1j8d4m226ayvrnis26d-emacs-magit-20160219.1702.drv
  /nix/store/sa2b0z5czlxl85rznbb7mjvckavdjv6s-emacs-with-packages-24.5.drv
```

which is a lot better than before but it's still not correct, because now `magit-popup` comes from `melpaStablePackages` rather than `melpaPackages`, like it should.
