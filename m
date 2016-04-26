From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple outputs for openssl
Date: Tue, 26 Apr 2016 17:36:04 +0000
Message-ID: <15011.c214822208@nixpkgs.nixlore.dev>
In-Reply-To: <15011@nixpkgs.nixlore.dev>
References: <15011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15011#issuecomment-214822208
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's completely normal. We don't duplicate files among outputs, instead `dev` propagates `out`. That's similar to major distros: `*-dev` packages contain extra files for development and depend on the runtime packages.

Before starting to assume about how it works, you may want to check out the docs: http://hydra.nixos.org/build/34390075/download/1/nixpkgs/manual.html#chap-multiple-output
