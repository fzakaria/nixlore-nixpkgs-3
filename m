From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-url: URLs containing special characters are not supported
Date: Fri, 18 Sep 2015 18:59:18 +0000
Message-ID: <6165.c141536009@nixpkgs.nixlore.dev>
In-Reply-To: <6165@nixpkgs.nixlore.dev>
References: <6165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6165#issuecomment-141536009
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchurl` is perfectly fine with such, only you need to also specify `name` of the _output_ path which is what mustn't contain some characters. I don't know if `nix-prefetch-url` has a parameter for that.
