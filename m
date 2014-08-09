From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inkscape cannot open dxf files (missing python-lxml)
Date: Sat, 09 Aug 2014 11:35:09 +0000
Message-ID: <3449.c51684338@nixpkgs.nixlore.dev>
In-Reply-To: <3449@nixpkgs.nixlore.dev>
References: <3449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3449#issuecomment-51684338
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inkscape seems to ignore the PYTHONPATH set in the wrapper when running extensions. Despite the #! at the top of the extension files, it also ignores that python version. It looks like it runs whatever python is found in the user's environment:

  $ PATH= PYTHONPATH= /nix/store/i2fljn2glm05w4ka58f0z84g8qg2fsx5-inkscape-0.48.4/bin/inkscape
  ... try to open the dxf file:
  Can't Spawn!!! spawn returns: Failed to execute child process "" (No such file or directory)

Adding python to the PATH for the wrapper works. I'll prepare a fix for this.

@aragnon if you want to use inkscape right now, you can run it like this:

  PATH=/nix/store/rr4vmi7zzbximnrfj7czya1wy4k0ii9d-python-2.7.8/bin:$PATH inkscape

You'll need to look up the correct path for your system, e.g. you can find the path to inkscape in the store with: readlink -f `which inkscape`; you can then have a look at the path in the first line of /nix/store/...somehash.../share/inkscape/extensions/inkex.py
