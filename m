From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotatogram-desktop: init at 1.1.5
Date: Sun, 15 Dec 2019 05:07:53 +0000
Message-ID: <75210.c565778697@nixpkgs.nixlore.dev>
In-Reply-To: <75210@nixpkgs.nixlore.dev>
References: <75210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75210#issuecomment-565778697
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This adds a lot of patches and files like `CMakeLists.inj`. Can those be fetched from somewhere (e.g. the AUR)?

No, preston significantly changed the directory tree in tdesktop v1.9.1, on which kotatogram-desktop v1.1.1 is based. I had to rewrite the patches almost from scratch (but I found a lot of unnecessary changes, most likely these patches were taken from flatpak - these changes are really needed there).
Only no-gtk2.patch remained unchanged.

The good news is that most patches will go away after 1-2 tdesktop/kotatogram updates (If they accept my PRs during this time).

Moreover, preston migrates to cmake: https://github.com/telegramdesktop/tdesktop/tree/cmake
