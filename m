From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for 16.09
Date: Fri, 09 Sep 2016 19:23:05 +0000
Message-ID: <18209.c246013393@nixpkgs.nixlore.dev>
In-Reply-To: <18209@nixpkgs.nixlore.dev>
References: <18209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18209#issuecomment-246013393
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We only use gnat for vhdl within nixpkgs, so no high priority IMO, but it seems like some classic mutliple-output problem, as it tries to find `${glibc.out}/include`. EDIT: I think I've got a solution, but I need a bit more testing. Oh, it will take some time: `enableParallelBuilding = !langAda;`.
