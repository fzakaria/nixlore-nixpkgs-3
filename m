From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: manual fails to build on master
Date: Tue, 01 May 2018 15:44:06 +0000
Message-ID: <37903.c385704009@nixpkgs.nixlore.dev>
In-Reply-To: <37903@nixpkgs.nixlore.dev>
References: <37903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37903#issuecomment-385704009
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A manual nixos/release.nix` is an incorrect command, as it builds manuals for multiple architectures.  I think you wanted `manual.x86_64-linux`.  It feels natural to me that that aarch64 manual would be built on aarch64...
