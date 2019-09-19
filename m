From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Add Go 1.13
Date: Thu, 19 Sep 2019 19:13:52 +0000
Message-ID: <68135.c533269537@nixpkgs.nixlore.dev>
In-Reply-To: <68135@nixpkgs.nixlore.dev>
References: <68135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68135#issuecomment-533269537
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvolosatovs one way to figure out what's causing the inconsistency is to compare the versions go-modules in the nix store. For instance, run `nix-build -A conftest.go-modules` to get the nix store path, then try a second time to get a second nix store path and finally `diff -Naur /nix/store/1... /nix/store/2...`.

We can discuss the solution after we figure out what's different.
