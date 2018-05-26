From: "jcrben" <jcrben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aescrypt: fix darwin build
Date: Sat, 26 May 2018 21:01:49 +0000
Message-ID: <41111.c392287904@nixpkgs.nixlore.dev>
In-Reply-To: <41111@nixpkgs.nixlore.dev>
References: <41111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41111#issuecomment-392287904
X-GitHub-Login: jcrben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~looks like the `makeFlags = [ "CC=cc" ];` method  requires `NIX_LDFLAGS = stdenv.lib.optionalString stdenv.isDarwin "-liconv";`~~ nevermind, I need it regardless

updated a bit - I can update to substituteInPlace if you really want but hoping this will be a pretty temporary patch anyhow
