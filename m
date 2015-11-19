From: "trishume" <trishume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Composable docker images with Nix
Date: Thu, 19 Nov 2015 18:26:00 +0000
Message-ID: <11156.c158146804@nixpkgs.nixlore.dev>
In-Reply-To: <11156@nixpkgs.nixlore.dev>
References: <11156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11156#issuecomment-158146804
X-GitHub-Login: trishume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is neat. Do you think it would be possible someday to have the layering work within the nix expressions? Could you have `baseImage = bashImage` and `bashImage = dockerImage { ... }` so that Nixpkgs could provide a generic baseImage attribute that lives in the nix store that other specialty images could layer on top of?

Also it sounds like with some tuning (figure out why gcc is pulled in) Nix could create the leanest container images of any OS since _exactly_ the minimal set of dependencies for any given program would be pulled in. That would be almost micro-kernel like.
