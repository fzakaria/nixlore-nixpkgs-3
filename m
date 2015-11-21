From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs Upstream Dependencies are Offline or Their Declared hash Differs from Actual hash
Date: Sat, 21 Nov 2015 13:26:47 +0000
Message-ID: <11177.c158640282@nixpkgs.nixlore.dev>
In-Reply-To: <11177@nixpkgs.nixlore.dev>
References: <11177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11177#issuecomment-158640282
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's what the `outputHash` grep is for, I believe. Only fixed-output derivations can access network and thus download http://nixos.org/nix/manual/#fixed-output-drvs. Usage of them for anything but fetches is rare in our nixpkgs, I think, except for the recently added `texlive` packages (all of them, i.e. thousands).
