From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/top-level: attrs -> attrsOf for system.build
Date: Sat, 15 Feb 2020 14:33:24 +0000
Message-ID: <80162.c586595967@nixpkgs.nixlore.dev>
In-Reply-To: <80162@nixpkgs.nixlore.dev>
References: <80162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80162#issuecomment-586595967
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `attrsOf unspecified` not work? Because `lazyAttrsOf` has the problem that conditional definitions aren't fully supported, meaning it should only be used where `mkIf false` definitions aren't meaningful (e.g. for `_module.args` in https://github.com/NixOS/nixpkgs/pull/70138), or if those definitions are handled separately (as I'm doing in https://github.com/NixOS/nixpkgs/pull/75584)
