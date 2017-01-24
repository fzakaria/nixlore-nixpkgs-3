From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing man pages
Date: Tue, 24 Jan 2017 09:03:54 +0000
Message-ID: <11501.c274746761@nixpkgs.nixlore.dev>
In-Reply-To: <11501@nixpkgs.nixlore.dev>
References: <11501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11501#issuecomment-274746761
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- We don't really consider them "separate packages", which is probably given by the history. *(I think deb/rpm would do so, as they're more binary-centric.  Their binary packages roughly correspond to our outputs; their source packages to our "packages"/derivations.)*
- `nix-env`: yes, that's the intended way. The current default version of `nix-env` still installs all outputs always; that's only changed by https://github.com/NixOS/nix/pull/815 and then your command will continue to work &ndash; it will *only* install that particular output and a default list otherwise (customizable per-package).
- `systemPackages`: yes, but additionally you can use a global option `programs.man.enable`; I now better describe that: fd26ad6.
