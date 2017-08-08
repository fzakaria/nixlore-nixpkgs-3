From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: where to put a disk image registry?
Date: Tue, 08 Aug 2017 15:10:45 +0000
Message-ID: <28030.c320986456@nixpkgs.nixlore.dev>
In-Reply-To: <28030@nixpkgs.nixlore.dev>
References: <28030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28030#issuecomment-320986456
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm thinking we should have some sort of `lib` sub-hierarchy for various sorts of image-building functions, and then an `images` section of nixpkgs. I'd refrain from calling them "disk" images specifically due to Docker and certain other systems having a slightly more nebulous definition of what an image really is.

It might be slightly controversial to have a part of nixpkgs that depends on the NixOS hierarchy though? The point is that non-NixOS systems should be able to (and can; I do it all the time) build NixOS images. I'd also like us to stick our other images into that namespace, for what it's worth. Things like our Ubuntu and CentOS test images.
