From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arion: init at 0.1.0.0
Date: Mon, 14 Oct 2019 13:58:10 +0000
Message-ID: <71092.c541693935@nixpkgs.nixlore.dev>
In-Reply-To: <71092@nixpkgs.nixlore.dev>
References: <71092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71092#issuecomment-541693935
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout, thanks for the extensive review!

The reason for the split is that I can use the same `arion.nix` both here and in the arion source project. I'll try to make it more like a `callPackage` package, but since most things are Haskell related, it's not going to be a big difference. For instance I can only inject `pkgs.haskell`, not `pkgs.haskell.lib` directly, let alone `pkgs.haskell.lib.justStaticExecutables`.
