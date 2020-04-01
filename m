From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evaluation error is blocking jobsets
Date: Wed, 01 Apr 2020 00:46:50 +0000
Message-ID: <83647.c606962446@nixpkgs.nixlore.dev>
In-Reply-To: <83647@nixpkgs.nixlore.dev>
References: <83647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83647#issuecomment-606962446
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may be a nix-side regression!

While my nix-daemon was `/nix/store/nk4px4bjp0kiss27n5dyrwsj9xgflwhp-nix-2.3`, it successfully eval'd `nixos/release-small.nix`.

Switching to the revision of nix shown on the Hydra footer (3e7aab81ce6787e01ea4ced5af1fc6a84e523762) the issue is cleanly reproducible.

I'll add that it also reproduces *quickly*! 1m10.799s, rather than more than an hour!
