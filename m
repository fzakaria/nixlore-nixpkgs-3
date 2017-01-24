From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [RFC] Add lifecycle stages to nixpkgs
Date: Tue, 24 Jan 2017 14:44:48 +0000
Message-ID: <22096.c274822656@nixpkgs.nixlore.dev>
In-Reply-To: <22096@nixpkgs.nixlore.dev>
References: <22096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22096#issuecomment-274822656
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't like Nix evaluation to print huge messages (or in fact any messages) because these end up spamming my console every time I run a Nix command. (In fact, commands like `nixos-rebuild` may well show the same message multiple times.)

As to the implementation, why not just put the check in `/default.nix`? There's already a version check there. We don't need a hidden file plus a library function that isn't actually generic enough to put in the library.

It may also be more appropriate to put the check in the NixOS evaluation (where we already have an `assertion` / `warnings` mechanism). After all, we have stable NixOS channels, not Nixpkgs channels.
