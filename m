From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs Contributors Guide refers to unquoted variables
Date: Thu, 29 Jun 2017 12:01:43 +0000
Message-ID: <26951.c311946056@nixpkgs.nixlore.dev>
In-Reply-To: <26951@nixpkgs.nixlore.dev>
References: <26951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26951#issuecomment-311946056
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, for examples I would start with looking at ordinary expressions that pass additional `NIX_CFLAGS_COMPILE` (and the wrapper for `gcc` that uses it).

The wrapper receives it via environment, and it is a list of multiple flags; basically we expect `gcc $NIX_CFLAGS_COMPILE "@$"` to work (even though there is a more complicated process involved)
