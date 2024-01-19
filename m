From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: rocket.chat
Date: Fri, 19 Jan 2024 08:51:15 +0000
Message-ID: <74686.c1899999238@nixpkgs.nixlore.dev>
In-Reply-To: <74686@nixpkgs.nixlore.dev>
References: <74686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74686#issuecomment-1899999238
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to hack a bit on a side, it's still not doable because of https://github.com/NixOS/nixpkgs/issues/254369.
I tried using `npmlock2nix`, and some more esoteric stuff (like using `synp` to convert the lockfile), but nothing worked.
I guess we'll have to wait till there's a better support for this new lockfile standard...

EDIT: the problem here is that `yarn.lock` AND `package.json` both use newer (breaking) standards that raise a SyntaxError on any tool meant to work with them.
