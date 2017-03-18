From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] KDE Applications: 16.12.2 -> 16.12.3
Date: Sat, 18 Mar 2017 15:37:13 +0000
Message-ID: <23992.c287553865@nixpkgs.nixlore.dev>
In-Reply-To: <23992@nixpkgs.nixlore.dev>
References: <23992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23992#issuecomment-287553865
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this broke `kdelibs`.
```
building path(s) ‘/nix/store/5pkd4b09fi5kxcp9nlglc1hr83ylahy8-kdelibs-4.14.30’, ‘/nix/store/v4ihf07as0a7kfmqmb95bav7ckqja0wd-kdelibs-4.14.30-dev’
unpacking sources
unpacking source archive /nix/store/75rf52ng7xkc67b3l0pga72xaf57zm9r-kdelibs-4.14.30.tar.xz
source root is kdelibs-4.14.30
setting SOURCE_DATE_EPOCH to timestamp 1488622505 of file kdelibs-4.14.30/threadweaver/threadweaver_export.h
patching sources
applying patch /nix/store/gyasjanjvadplk0qjzik2690fsv3mwyp-0001-old-kde4-cmake-policies.patch
patching file cmake/modules/FindKDE4Internal.cmake
applying patch /nix/store/cbr4r0rk2ncabrn2hynv3gnfz5c1bz8v-0002-polkit-install-path.patch
patching file kdecore/auth/ConfigureChecks.cmake
applying patch /nix/store/d7kw150x6s05qy6iraiscaz35h45xrin-0003-remove_xdg_impurities.patch
patching file kdecore/kernel/kstandarddirs.cpp
patching file solid/solid/xdgbasedirs.cpp
applying patch /nix/store/vjd6m2bz34b0q6wf095whhqyiircvyim-SanitizeURLsBeforePassingThemToFindProxyForURL.patch
patching file kio/misc/kpac/script.cpp
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file kio/misc/kpac/script.cpp.rej
builder for ‘/nix/store/abh5kg86avs0prg1ndyshm37rhxk6yh1-kdelibs-4.14.30.drv’ failed with exit code 1
```
