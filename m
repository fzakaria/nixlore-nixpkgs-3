From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lua: std._debug / std.normalize rename + move to automated.
Date: Sun, 14 Apr 2019 09:32:56 +0000
Message-ID: <57945.c482938015@nixpkgs.nixlore.dev>
In-Reply-To: <57945@nixpkgs.nixlore.dev>
References: <57945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57945#issuecomment-482938015
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Luarocks checks that /nix/store is writable before writing (which fails on darwin but not on linux).
Thanks to sphalerite on irc, I believe the difference in behavior for luarocks + nix might stem from https://github.com/NixOS/nix/blob/master/src/libstore/build.cc#L2871-L2876 . I put it here as a reminder. I hope a darwin user can dig into this so that we can fix the luarocks check or the nix darwin path.
