From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typora: build without electron_5 dependency
Date: Thu, 19 Sep 2019 01:09:17 +0000
Message-ID: <69065.c532923429@nixpkgs.nixlore.dev>
In-Reply-To: <69065@nixpkgs.nixlore.dev>
References: <69065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69065#issuecomment-532923429
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't patch in hunspell dicts [path] unless one of the asar archives are unpacked and then patched[ and then recompressed]. Their implementation is clunky, since they just clone the read-only directory if it doesn't exist to `~/.config/Typora/dictionaries` and it ends up being empty.
