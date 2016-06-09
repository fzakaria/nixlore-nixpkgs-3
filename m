From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildEnv.pl problems
Date: Thu, 09 Jun 2016 12:30:42 +0000
Message-ID: <16048.c224880333@nixpkgs.nixlore.dev>
In-Reply-To: <16048@nixpkgs.nixlore.dev>
References: <16048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16048#issuecomment-224880333
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is _not_ during building binutils. It's during `buildEnv`: probably some bug in it triggered by the combination you've installed by `nix-env`. The bug is probably "portable". IIRC there were problems if there's a symlink-directory collision. Note that `buildEnv` is about to [get rewritten](https://github.com/NixOS/nix/issues/341) soonish and you're affected by the copy living in a different repository.
