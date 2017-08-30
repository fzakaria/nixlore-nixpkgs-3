From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: add the strongswan-swanctl service
Date: Wed, 30 Aug 2017 18:52:10 +0000
Message-ID: <27958.c326084984@nixpkgs.nixlore.dev>
In-Reply-To: <27958@nixpkgs.nixlore.dev>
References: <27958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27958#issuecomment-326084984
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz that could be a valid concern. I can think of a few potential disadvantages:

* NixOS configuration evaluation time. I can imagine that more modules and more options means longer evaluation times. This should be easy to test: time the evaluation of an empty NixOS configuration without the strongswan-swanctl module and one with the module.

* Maintenance: more NixOS options means more work maintaining those options when a new strongSwan is released. Last week there was a [new strongSwan release](https://github.com/NixOS/nixpkgs/pull/28485) and I updated this PR with some new options. The way approached it was to take the diff of the [conf](https://github.com/strongswan/strongswan/tree/master/conf) directory (`git diff 5.5.3..5.6.0 conf`). This directory contains the option definitions and diffing it will show exactly which options to remove, change or add. While writing this I realize that the swanctl options are in a different directory (namely [src/swanctl/swanctl.opt](https://github.com/strongswan/strongswan/blob/5.6.0/src/swanctl/swanctl.opt) which I forgot to diff. What I will do for now is to add instructions in the .nix files how to update the options. I will also add the new swanctl options that I forgot to add. (**Please give me a day to fix this**). For the future we can reduce the maintenance work by generating the NixOS options from the options in the `.opt` file like I suggested in [this TODO](https://github.com/LumiGuide/nixpkgs/blob/b1bab8cff348ac743ecc6734f1852a16db41a9a2/nixos/modules/services/networking/strongswan-swanctl/module.nix#L9). 

Are there other potential disadvantages of having lots of NixOS options?

The advantages to moving the strongSwan configuration from text files to NixOS options are, more type safety (things go wrong at evaluation-time rather then at strongSwan run-time) and better composability.
