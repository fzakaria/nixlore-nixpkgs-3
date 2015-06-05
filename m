From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bring back modulesPath
Date: Fri, 05 Jun 2015 13:13:30 +0000
Message-ID: <8188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8188
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm thinking of bringing this line back:

https://github.com/NixOS/nixpkgs/commit/f69ce50529c5108d4dababfd221652ace55264bd#diff-e29cca50467118cb72b2d2c8f97cd7caL60

and getting rid of nixos/modules/misc/extra-arguments.nix. Does anyone have objections? I fully buy the ability to pass arguments in the module system using `_module.args`, but if it doesn't work (and breaks in a horrible way) for the most common use case (`modulesPath` in imports), that seems bad and the cost of restoring the old way seems pretty low.

Anyone have objections? I can make the change if nobody objects. Ideally, I'd like it in 15.06, since it's getting in the way of some work I'm trying to squeeze into 15.06.

cc @nbp @shlevy @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8188
