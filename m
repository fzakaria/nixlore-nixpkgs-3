From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restrict nixpkgs
Date: Thu, 03 Mar 2016 15:57:33 +0000
Message-ID: <13625.c191825842@nixpkgs.nixlore.dev>
In-Reply-To: <13625@nixpkgs.nixlore.dev>
References: <13625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13625#issuecomment-191825842
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that purging _all/most_ unfree SW from nixpkgs would be a major change, as there's some rather popular stuff, firmware and drivers (e.g. flash, nvidia, skype). Unfree packages are hidden by default and not built by Hydra, but they _are_ there and they're easy to enable. IMHO that's a good compromise.

Then there are stronger kinds of restrictions that are less common and make life harder:
- Non-redistributability. (Even `nix-copy-closure` becomes dangerous.)
- Some parts can't be downloaded automatically (or doing so is legally dubious). Currently we have ~30 such packages in nixpkgs: `git grep -l requireFile | wc -l`.
- It can't be used without charge.

##### I suggest:
1. Agree on where to draw the line, and document that.
2. Setup a separate nixpkgs-restricted repo. If there's consensus it doesn't belong into official http://github.com/NixOS, I'm willing to accomodate it on http://github.com/vcunat.
3. Agree on a way how to plug them together smoothly.
