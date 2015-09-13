From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault: bzflag and Red Eclipse fail to run on non-NixOS, likely Mesa version mismatch
Date: Sun, 13 Sep 2015 16:41:12 +0000
Message-ID: <9840.c139893558@nixpkgs.nixlore.dev>
In-Reply-To: <9840@nixpkgs.nixlore.dev>
References: <9840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9840#issuecomment-139893558
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> libX11.so.6 => not found

@joepie91 This is almost certainly (part) of the problem. Can you check where the unmodified libGL gets libX11 from? That path will need to be added to the RPATH of the modified libGL.
