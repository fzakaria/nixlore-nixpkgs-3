From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: add support for specifying additional nix paths
Date: Mon, 17 Jun 2019 08:41:26 +0000
Message-ID: <63201.c502590095@nixpkgs.nixlore.dev>
In-Reply-To: <63201@nixpkgs.nixlore.dev>
References: <63201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63201#issuecomment-502590095
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Replacing `NIX_PATH` with Something Better™ (Flakes?). I don't have any wonderful short-term ideas, unfortunately.

I don't see how flakes will be able to replace the include paths at all. It might work for custom package sources but not for things like passing extra inputs to your builds. The user we encountered on the weekend had to use it to pass some SSH configuration into the build process. Also being able to use `<mypkgs>` in any expression on my system can probably not be replaced by `whatever.flakes { url=  https://notgithub.com/foo/bar; branch = …}` since it becomes very repetitive.
