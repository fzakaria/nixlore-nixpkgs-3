From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] all-packages.nix: Use pkgs ("self") instead of res (next stage super)
Date: Thu, 24 Jan 2019 13:12:18 +0000
Message-ID: <51527.c457191321@nixpkgs.nixlore.dev>
In-Reply-To: <51527@nixpkgs.nixlore.dev>
References: <51527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51527#issuecomment-457191321
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst, I read that as deleting the whole `pkgs` parameter, perhaps relying on `callPackage`.

I prefer to avoid the `with` keyword with the repl as the only exception, because it makes finding a declaration harder and it makes static scope checking impossible.

My original goal was to solve the previous inconsistent naming as done in #51401.
I don't feel very strongly about this pr, so feel free to improve it as you please.
