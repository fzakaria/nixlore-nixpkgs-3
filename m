From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.{system,localSystem,crossSystem} *values* are useless
Date: Sun, 17 Jul 2022 15:53:00 +0000
Message-ID: <49765.c1186551445@nixpkgs.nixlore.dev>
In-Reply-To: <49765@nixpkgs.nixlore.dev>
References: <49765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49765#issuecomment-1186551445
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> just dropping a thought that was floating around in my brain: `nixpkgs.targetSystem`, which is currently `nixpkgs.crossSystem.system` should probably be set by `nixos-generate-config` in `hardware-configurationx.nix` since its a static property of the target system.

Done in
 - https://github.com/NixOS/nixpkgs/pull/177672

while the `system` parameter becomes optional in favor of the well-defined in-module variables in
 - https://github.com/NixOS/nixpkgs/pull/177012

This should become the new way of doing things in NixOS, but I'm taking a very conservative approach so as to validate the solution and to avoid any unnecessary disruption.

Nixpkgs would also benefit from such a change, allowing `buildPlatform` and `hostPlatform` to be set directly, although there the pain isn't felt as much because all consumers already have access to well-defined variables to read from. It's just the nixpkgs invocation that's a little odd.
