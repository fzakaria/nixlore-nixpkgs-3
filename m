From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs: introduce `package-list.nix` and `trivialPackages` stage
Date: Fri, 25 Jan 2019 11:45:49 +0000
Message-ID: <50643.c457548231@nixpkgs.nixlore.dev>
In-Reply-To: <50643@nixpkgs.nixlore.dev>
References: <50643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50643#issuecomment-457548231
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, before I suspended this (temporary) I, too, decided to go with a simple attrset and only offload the `callPackage`. My motivation for the list route was conceptual simplicity, but going the list route is just too hard with all the weird discrepancies between attr and file names the current `./all-packages.nix` has, which adds to the complexity of the mapping function, which quickly reduces any efficiency gains to nil.

> - I don't observe "metrics improved"

No changes for `nix-env -qa` metrics? On either variant?
