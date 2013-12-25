From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Aegisub: New Package
Date: Wed, 25 Dec 2013 13:05:23 +0000
Message-ID: <1400.c31198913@nixpkgs.nixlore.dev>
In-Reply-To: <1400@nixpkgs.nixlore.dev>
References: <1400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1400#issuecomment-31198913
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think having asserts on the versions of expression inputs is unusual. When calling a function in all-packages.nix with e.g. "lua = lua5_1" one generally assumes that it is because it the package is incompatible with anything newer than that.

And if you do add an assert, where should the "assert boundary" end? Should only lua and wxGTK be checked? Or should all inputs be checked? Hm, no I don't think checking versions on build input is a good idea. I think it will just be extra work for little gain. Think about it, after some update of the expression all the asserts probably become out-of-sync.
