From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils update to 2.23.2 breaks builds
Date: Tue, 03 Sep 2013 19:56:00 +0000
Message-ID: <909.c23741908@nixpkgs.nixlore.dev>
In-Reply-To: <909@nixpkgs.nixlore.dev>
References: <909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/909#issuecomment-23741908
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When we're mentioning this... there are similar linking errors (or consequent configure errors) in many packages. I don't have a clue why this happens. As I wrote in e-mail:

There are also some other very strange linking regressions against master, e.g.:

http://hydra.nixos.org/job/nixpkgs/stdenv/popplerQt4.x86_64-linux
http://hydra.nixos.org/job/nixpkgs/stdenv/amule.x86_64-linux
(I've seen some others IIRC.)

I checked the poppler case, and the requested libraries _are_ found by ldd (as they are on RPATH), and interestingly they're reported as unused by ldd -u.
