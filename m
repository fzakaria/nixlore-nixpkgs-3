From: "woehr" <woehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Upgrade Rust compiler
Date: Mon, 02 Mar 2015 20:18:40 +0000
Message-ID: <6623.c76807295@nixpkgs.nixlore.dev>
In-Reply-To: <6623@nixpkgs.nixlore.dev>
References: <6623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6623#issuecomment-76807295
X-GitHub-Login: woehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've finally fixed everything. So, to summarize:
- The git version of racerRust that was in nixpkgs would build with alpha (a downgrade of the compiler version) but not alpha2 (or master)
- Options were add the "old" master a833337 or upgrade racer
- Updated racer to latest commit (Feb 28) which builds with the new rustcMaster
- Rust broke cargo (by making crates starting with hyphens illegal)
- Updated cargoSnapshot
- Needed to change installPhase of cargoSnapshot the bin, etc, lib, share directories were moved into a cargo directory
- Updated racerRust now builds with (new) rustcMaster.

Yay!
