From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merging x-updates
Date: Thu, 16 May 2013 15:43:21 +0000
Message-ID: <490.c18009535@nixpkgs.nixlore.dev>
In-Reply-To: <490@nixpkgs.nixlore.dev>
References: <490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490#issuecomment-18009535
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I _carefully_ ported some patches from ubuntu/debian to new mesa version, chose again mesa configuration, and **split mesa** so mesa_drivers are separate now (bigger and depend on llvm).

The current WIP is in https://github.com/NixOS/nixpkgs/commits/x-updates, some minor config changes were also needed in NixOS https://github.com/NixOS/nixos/commits/x-updates . Hydra should start rebuilding this soon, so you won't have to do it yourselves.

My testing: I tried 64-bit linux + nouveau + wine + steam + Portal (32-bit) and also 64-bit glxgears. All seems fine and fast :-), only some textures in Portal were over-lighted, but that didn't seem serious (I've always used proprietary, so I don't know if it's changed).

**Please, test and report**... so we can merge whole x-updates soon.
