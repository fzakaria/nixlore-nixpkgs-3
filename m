From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Hardened compiler flags by default
Date: Wed, 10 Aug 2016 07:39:53 +0000
Message-ID: <12895.c238789585@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895#issuecomment-238789585
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz and me have reserved time on friday to write a blog post on this topic and finish the documentation. Functionality-wise this should be ready now, although having someone test KDE and Gnome would be nice as all of us run i3 or xmonad. (cc @ttuegel, @lethalman)

For all wanting to test if hardening is enabled:

```
$ nix-build -A checksec -A nginx                  
/nix/store/rcjz7dhblnrkkj032mhjbvbmcz5x60n1-checksec-1.5
/nix/store/007k91wd18x4gddx5gm0s8zvc30ww945-nginx-1.10.1
$ ./result/bin/checksec --dir `readlink ./result-2`/bin/
RELRO           STACK CANARY      NX            PIE             RPATH      RUNPATH      FILE
Full RELRO      Canary found      NX enabled    PIE enabled     No RPATH   RUNPATH      /nix/store/007k91wd18x4gddx5gm0s8zvc30ww945-nginx-1.10.1/bin/nginx
```

Mind that nginx has `PIE` enabled additionally, that will vary accross binaries, but the other flags should match.
