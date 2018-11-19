From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: switch the package installation prefix from `nixos.` to `nixpkgs.`
Date: Mon, 19 Nov 2018 10:48:34 +0000
Message-ID: <50427.c439850766@nixpkgs.nixlore.dev>
In-Reply-To: <50427@nixpkgs.nixlore.dev>
References: <50427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50427#issuecomment-439850766
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modifying `~/.nix-defexpr` from the login script is the kind of stateful, untracked configuration change that doesn't fit very well in NixOS.

Also given that many systems are already barely able to evaluate Nixpkgs, evaluating it twice isn't really an option.
