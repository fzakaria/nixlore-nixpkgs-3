From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-lib.nix: initialize pkgs for the currentSystem
Date: Wed, 23 Oct 2019 15:48:38 +0000
Message-ID: <71791.c545509558@nixpkgs.nixlore.dev>
In-Reply-To: <71791@nixpkgs.nixlore.dev>
References: <71791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71791#issuecomment-545509558
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've been _eliminating_ the use of `currentSystem` because it doesn't work in pure evaluation mode ([da5fc5c](https://github.com/NixOS/nixpkgs/commit/da5fc5c985a77c40bec34c027202132e46a0e81e), [7eb332a](https://github.com/NixOS/nixpkgs/commit/7eb332af5d6e4ed76030f84d68bb62eaca7fdac2)). Note that the `nix` command will default to pure mode in the future. So reintroducing `currentSystem` is not a good idea IMHO.

`builtins.currentSystem` still seems like a better thing than hardcoding "x86_64-linux" everywhere. I think a compromise might be to add a "currentSystem" arg here that Nix could some day provide automatically. I think `pure-eval` mode can handle this?
