From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nomad: "Nomad UI is not available in this binary."
Date: Sun, 07 Jul 2019 13:07:59 +0000
Message-ID: <64410.c508998477@nixpkgs.nixlore.dev>
In-Reply-To: <64410@nixpkgs.nixlore.dev>
References: <64410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64410#issuecomment-508998477
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is correct. We do not ship the Nomad UI because we would have to vendor all the javascript dependencies which amounts to a few-thousand extra packages in the package set just for Vault/Nomad which is really difficult to get working on nixpkgs and increases the source code size by quite a bit .  We have the same problem with Vault on which I gave up trying to get it to work. The PR for that is here: https://github.com/NixOS/nixpkgs/pull/49082  which might help you get it working for Nomad.    If you have ideas on how to get this into nixpkgs elegantly without it getting in the way, i'm happy to hear about it. Otherwise I think it might be more suitable to put nomad and vault UI in some outside package repository like  https://github.com/nix-community/NUR

Consul UI works because the authors commit the resulting _compiled_ javascript to their github repository. This means we don't have to install all the npm packages ourselves.    I asked hashicorp if they were interested to do the same with nomad and vault, but they were not open to this idea. Hence we're shipping without UI.
