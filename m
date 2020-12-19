From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen tearing with DRI3 enabled on Intel
Date: Sat, 19 Dec 2020 09:45:30 +0000
Message-ID: <19231.c748450038@nixpkgs.nixlore.dev>
In-Reply-To: <19231@nixpkgs.nixlore.dev>
References: <19231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19231#issuecomment-748450038
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sadly since 20.09, using the intel driver causes OpenGL applications to crash

Uhm, the `xf86-video-intel` package hasn't been updated since 20.03. The problem has probably been introduced by mesa xorg-server. Since I don't see any report of crashes in their issue tracker, it could very well be Nixpkgs has an outdated revision: you could try to override the package to use a more recent commit and see it that solves the crashes.

I can give you directions, if yu want to try.
