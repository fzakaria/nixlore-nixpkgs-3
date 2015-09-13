From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault: bzflag and Red Eclipse fail to run on non-NixOS, likely Mesa version mismatch
Date: Sun, 13 Sep 2015 17:50:24 +0000
Message-ID: <9840.c139899310@nixpkgs.nixlore.dev>
In-Reply-To: <9840@nixpkgs.nixlore.dev>
References: <9840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9840#issuecomment-139899310
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would think it's possible for libGL to use a different libX11 than the ELFs using that libGL, but I don't remember the linking mechanism anymore.

It is, but we are overriding libGL with LD_LIBRARY_PATH. If we put libX11 on the same path, we will override that, too. That's why we're setting RPATH for libGL, so it can use its own libX11.
