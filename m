From: "proteansec" <proteansec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build fails due to unpack-bootstrap-tools.sh:unxz for arbitrary package
Date: Thu, 06 Oct 2016 12:35:24 +0000
Message-ID: <19202.c251948481@nixpkgs.nixlore.dev>
In-Reply-To: <19202@nixpkgs.nixlore.dev>
References: <19202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19202#issuecomment-251948481
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I modified the https://github.com/NixOS/nixpkgs-channels/blob/nixos-unstable/pkgs/stdenv/linux/scripts/unpack-bootstrap-tools.sh#L2 into the following:

> echo Unpacking the bootstrap tools...$builder : $out : $tarball : $(unxz --help) 

When rebuilding the package, the following was displayed to stdout, where the **unxz** was not found - thanks @matejc .

> /nix/store/vcglbrdajzbp72cxa2br8x9zl71a2jij-unpack-bootstrap-tools.sh: line 2: unxz: not found

This isn't specific to vagrant, but the build fails with every package, which is why I'm changing the title of this issue.
