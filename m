From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Mon, 19 Dec 2016 02:41:17 +0000
Message-ID: <21268.c267869725@nixpkgs.nixlore.dev>
In-Reply-To: <21268@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#issuecomment-267869725
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand how the n-1 thing is a good principle; it seems like it would cause you to rebuild some dependencies unnecessarily (e.g. having a zlib at stage k and another one at k+1).  My [earlier comment](https://github.com/NixOS/nixpkgs/pull/21268#issuecomment-267850894) is an example where you want to have several dependencies that come from stage n-2.  And if we're talking about a normal library and normal program they both would come from the same (final) stage.  Also, libc needs to be special because it is part of stdenv.
