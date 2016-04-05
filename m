From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv_32bit.gcc is broken, breaking e.g. virtualbox
Date: Tue, 05 Apr 2016 19:53:27 +0000
Message-ID: <14465.c205967078@nixpkgs.nixlore.dev>
In-Reply-To: <14465@nixpkgs.nixlore.dev>
References: <14465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14465#issuecomment-205967078
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I do not think this is #14000, as I verified that I got the same checksums, and this also includes some `pkgsi686` packages.  Otherwise, if I am wrong, a bisect should tell you which commit caused the problem.

I guess this is more likely to be the stdenv merge which happened after #14000.  In which case we might also have the problem on 16.03.
