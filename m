From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrapQtAppsHook: wrap binaries in libexec
Date: Tue, 16 Jul 2019 23:39:36 +0000
Message-ID: <64720.c512042017@nixpkgs.nixlore.dev>
In-Reply-To: <64720@nixpkgs.nixlore.dev>
References: <64720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64720#issuecomment-512042017
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, after inspecting `dolphin` it's not being wrapped so it gets that error at runtime...
Pretty confused by that.

@ttuegel I was also looking at the wrapper make for `okular` and it has these entries
```
export XDG_DATA_DIRS='/nix/store/i5s8firmgld1wc8b9fsbq8kivwv51lw2-cmake-3.14.5/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/01a3dppfi3rv03m8yx2nwxbkklggyzf9-pkg-config-0.29.2/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
```

I'm almost certain those dependencies shouldn't be collected for the wrapper.
