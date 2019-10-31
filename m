From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-lib.nix: initialize pkgs for the currentSystem
Date: Thu, 31 Oct 2019 21:19:16 +0000
Message-ID: <71791.c548573124@nixpkgs.nixlore.dev>
In-Reply-To: <71791@nixpkgs.nixlore.dev>
References: <71791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71791#issuecomment-548573124
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh unfortunately I discovered today that the `nixpkgsArgs = { system = "x86_64-darwin"; };` workaround doesn't work because it [overrides the system argument passed to `packageSet'`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/release-lib.nix#L25) thereby causing `release-lib` to only create jobs for `x86_64-darwin`.

@edolstra what about introducing an additional `system` argument to `release-lib` which defaults to `builtins.currentSystem`? That will solve the problem in the OP and allow users who use pure mode to override it to `x86_64-linux`.

I've forced-pushed the aforementioned approach to this PR.
