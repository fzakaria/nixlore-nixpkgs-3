From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengl: provide swrast as fallback when no GL drivers are found
Date: Sat, 06 Jul 2019 05:46:05 +0000
Message-ID: <62177.c508899485@nixpkgs.nixlore.dev>
In-Reply-To: <62177@nixpkgs.nixlore.dev>
References: <62177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62177#issuecomment-508899485
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building glxinfo from this branch on debian, and I get the following result:
```
cycle detected in the references of '/nix/store/lwg87blivdmh3sfkgb3703hwxjbdgl0r-mesa-noglu-18.3.4-drivers' from '/nix/store/ns68h0xiakx3gaanxr5163y6j3nqm09y-mesa-noglu-18.3.4-swrast'
cannot build derivation '/nix/store/f79znzzhv1xb5vkb5pka4mykpz2zwzk5-libGL-1.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/f79znzzhv1xb5vkb5pka4mykpz2zwzk5-libGL-1.0.0.drv' failed
```

being somewhat a newbie on nix, I am missing something? (building with `nix-shell $NIXPKGS -A glxinfo` with the branch checkout in NIXPKGS)
