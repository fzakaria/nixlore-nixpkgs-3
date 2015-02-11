From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.gcc fails to build on OS X
Date: Wed, 11 Feb 2015 16:04:42 +0000
Message-ID: <6148.c73907048@nixpkgs.nixlore.dev>
In-Reply-To: <6148@nixpkgs.nixlore.dev>
References: <6148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6148#issuecomment-73907048
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tel cool! I also put some time against gcc4.8 on pure-darwin, and encountered more issues. It looks like the purification phase that tells gcc not to look in system include directories doesn't work properly on darwin, and I put that work on pause for other reasons.

In the meantime, I'd be happy to merge any changes you've found were necessary. Also note that the gnu binutils (containing `c++filt` among other things) work on pure-darwin now.
