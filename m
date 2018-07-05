From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimp: 2.10.2 -> 2.10.4
Date: Thu, 05 Jul 2018 11:48:29 +0000
Message-ID: <43066.c402696630@nixpkgs.nixlore.dev>
In-Reply-To: <43066@nixpkgs.nixlore.dev>
References: <43066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43066#issuecomment-402696630
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GEGL-0.4.4 2018-06-02
=================

Core
-------
Point filters with need for format conversion of input are now parallel.
Added swap-reading, swap-writing, swap-read-total and swap-write-total
properties to GeglStats.

Buffer
-------

Trim tile-cache when shrinking.
Added reading locks to tiles further improving concurrent access tolerance of
GeglBuffer.

Operations
--------------
threshold: operating format changed from linear to perceptual
unsharp-mask: add rename standard-deviation and scale properties to 'Radius'
 and 'Amount', add 'Threshold' property.
recursive-transform now supports applying multiple transformations
simultanously.
Fixed integer overflow due to logic error in pixelize.
New operation: gegl:abs which negates negative values.
New operation in workshop: selective-hue-saturation.
