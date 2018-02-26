From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix.conf: create function for creating this file
Date: Mon, 26 Feb 2018 11:26:42 +0000
Message-ID: <35662.c368470652@nixpkgs.nixlore.dev>
In-Reply-To: <35662@nixpkgs.nixlore.dev>
References: <35662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35662#issuecomment-368470652
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos=import <nixpkgs/nixos>` is the typical context.

A typical invocation is `etcSelectPrefix "nix/" { nix = { useSandbox = true; }; }`

My current helper library is https://github.com/7c6f434c/lang-os/blob/master/use-from-nixos.nix and its use is https://github.com/7c6f434c/lang-os/blob/master/system-etc-pieces.nix and https://github.com/7c6f434c/lang-os/blob/master/local/test-system.nix (`etcSelect…` calls)

As of scope — I think the main question is «can we agree to keep `/etc`, and `/etc/nix/` there, for a longer time than a module system; and does Nixpkgs as a project commit not to do completely crazy scoping that makes the entries invisible from outside». Because if the answer is «Yes there is a commitment.», an implementation against the current NixOS code is small. And I need to maintain it for a comfortable environment anyway.

Of course, adding `makeNixConf` to Nixpkgs further normalizes splitting the implementation from coordination/configuration as implemented by NixOS module system which does sound nice…
