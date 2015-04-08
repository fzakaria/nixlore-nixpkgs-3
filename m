From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix `bind` broken build
Date: Wed, 08 Apr 2015 14:14:14 +0000
Message-ID: <7000.c90929337@nixpkgs.nixlore.dev>
In-Reply-To: <7000@nixpkgs.nixlore.dev>
References: <7000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7000#issuecomment-90929337
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My impression is that we should build BIND with `--without-json` or something like that to prevent it from picking up the library from an impure location. Or, alternatively, we might be able to replace `/usr`-based search paths in the configure script with non-sense to make sure those kind of tests always fail.
