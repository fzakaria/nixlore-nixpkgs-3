From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arm64: firefox install is very slow on pre-alpha NixOS Packet 2A if you don't explicitly use --cores 96 -j 96
Date: Thu, 13 Apr 2017 15:06:08 +0000
Message-ID: <24876.c293922428@nixpkgs.nixlore.dev>
In-Reply-To: <24876@nixpkgs.nixlore.dev>
References: <24876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24876#issuecomment-293922428
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, of course, if you don't use `--cores` or equivalent, there's no make-level parallelism.  On nixos you can e.g. set `nix.buildCores = 0;`.  The default `= 1` is perhaps questionable...
