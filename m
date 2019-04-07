From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] plasma-5: 5.14.5 -> 5.15.2
Date: Sun, 07 Apr 2019 10:58:21 +0000
Message-ID: <55650.c480579768@nixpkgs.nixlore.dev>
In-Reply-To: <55650@nixpkgs.nixlore.dev>
References: <55650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55650#issuecomment-480579768
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

relevant diff of startkde between 5.14.5 and 5.15.2 :
```
342c344
< LD_BIND_NOW=true /nix/store/4p630wybyrzrggmjb5hm6c6nr19wq4g9-plasma-workspace-5.15.2/lib/libexec/kf5/start_kdeinit_wrapper --kded +kcminit_startup
---
> LD_BIND_NOW=true /nix/store/iy34pfyzm86g7wmw6pqd36zjc8z2h3vm-kinit-5.54.0/lib/libexec/kf5/start_kdeinit_wrapper --kded +kcminit_startup
```
Maybe overriding this variable to the proper path would solve the issue : https://github.com/KDE/plasma-workspace/blob/c69acc0973a5a58de5f9ea0a25fa183b09bfe6b8/startkde/startkde.cmake#L252

Relevant variable in plasma-workspace package : https://github.com/NixOS/nixpkgs/blob/34a67fba04742dcbda122c50adec0d4b1871c38b/pkgs/desktops/plasma-5/plasma-workspace/default.nix#L48
