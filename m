From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to run 64 bit programs with wine?
Date: Mon, 19 Nov 2018 11:26:48 +0000
Message-ID: <50615.c439861623@nixpkgs.nixlore.dev>
In-Reply-To: <50615@nixpkgs.nixlore.dev>
References: <50615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50615#issuecomment-439861623
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wine: WINEARCH set to win64 but '/root/.wine64' is a 32-bit installation.

WINEARCH needs to be set correctly, when the folder is created. You can create a new folder, by setting WINEPREFIX at the same time.

> above my service, but shouldnt the wine pkg include 64bit as default?

nope, we had this for a short time, but it got [reverted](https://github.com/NixOS/nixpkgs/commit/60a0bb7f66fd51a5b935ed50f8f39a34a5fc55cc#diff-3ebae23b2c8a53271340bdc4c917c812), due to huge closure size.
