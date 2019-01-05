From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra with extra mods
Date: Sat, 05 Jan 2019 15:55:08 +0000
Message-ID: <53300.c451666658@nixpkgs.nixlore.dev>
In-Reply-To: <53300@nixpkgs.nixlore.dev>
References: <53300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53300#issuecomment-451666658
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does one use the engines and mods?

Both engines and mods provide you with OpenRA mods to play. The difference is that an engine provides several mods as part of the engine, and out-of-tree (or out-of-engine if you will) mods provide only that particular mod.

For example `nix-build '<nixpkgs>' --attr openraPackages.engines.stable` provides `./result/bin/openra-{cnc,d2k,ra,ts}`, and `nix-build '<nixpkgs>' --attr openraPackages.mods.ss` provides just `./result/bin/openra-ss`

Even though I do not know of any engine forks that provide other mods as part of the engine, it was easy to define engines like mods in a generic way and it would for example now also allow for a bleeding edge version of the OpenRA engine to exist.

The out-of-tree mods require the source code of the engine as part of their building process. And the engine needed is always some specific version of OpenRA or some fork of it.
