From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of builderDefsPackage
Date: Thu, 04 Feb 2016 16:01:50 +0000
Message-ID: <4210.c179916962@nixpkgs.nixlore.dev>
In-Reply-To: <4210@nixpkgs.nixlore.dev>
References: <4210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4210#issuecomment-179916962
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the way it's done currently is rather hacky. Upstream apparently maintains a list of scripts which gets into `${texlive.bin.core.out}/share/texmf-dist/scripts/texlive/scripts.lst`, so I just symlink those that are present, using their basenames.
