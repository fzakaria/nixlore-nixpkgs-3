From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt5.wrapQtAppsHook: wrap more than just ELF's
Date: Thu, 25 Jul 2019 19:55:10 +0000
Message-ID: <65372.c515190893@nixpkgs.nixlore.dev>
In-Reply-To: <65372@nixpkgs.nixlore.dev>
References: <65372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65372#issuecomment-515190893
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/7d6ab0ad7a5a5b1765a6d70b5df861d14e3c3482 didn't actually break this, It probably didn't work even before this since it used to be conditioned on `isQtApp`.

Initially I removed this like you've done here, but I had to restore a similar behavior because of issues I noticed in the plasma5 session
https://github.com/NixOS/nixpkgs/pull/64720#issuecomment-512083023.

Possibly something there shouldn't be wrapped, but since it's added unconditionally when using `qt5.mkDerivation` it may be difficult to figure out what.
And even then, It may be a good idea for these scripts to at least wrap `XDG_DATA_DIRS`.
