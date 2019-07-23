From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: Decide and document scope of configuration
Date: Tue, 23 Jul 2019 11:44:42 +0000
Message-ID: <51630.c514175295@nixpkgs.nixlore.dev>
In-Reply-To: <51630@nixpkgs.nixlore.dev>
References: <51630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51630#issuecomment-514175295
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing this out @danbst, the RFC is very relevant to this issue, it addresses multiple concerns mentioned here.

A structural `config` option should remove the need for stringly-typed `extraConfig` options. A structural version allows merging of multiple assigments correctly, introspection into its value, a flexible assignment of defaults and not needing hardcoded defaults. It also makes sure all upstream settings can be assigned, without having to maintain all of them in NixOS.

And with such an option, it then makes a lot of sense to limit the amount of additional NixOS options for specific settings to the ones that most people will be using, therefore decreasing the maintenance burden and module size.

I am currently in the process of rewriting a big part of the RFC in order to address the comments on it.
