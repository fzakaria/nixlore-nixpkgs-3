From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken pkg-config patch for Requires.private
Date: Wed, 04 Sep 2013 19:06:50 +0000
Message-ID: <292.c23815447@nixpkgs.nixlore.dev>
In-Reply-To: <292@nixpkgs.nixlore.dev>
References: <292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292#issuecomment-23815447
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, we can't drop it. IIRC the problem is that without the patch pkgconfig checks for .pc files of libs that aren't needed (just transitive dependencies not needed at runtime).

It's all unfortunate, as there is no clear agreement on this upstream, and the behaviour is still bad for us. It would also be nice to port this patch to some newer version, the one we have is really old.
