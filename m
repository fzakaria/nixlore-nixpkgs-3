From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Thu, 19 Dec 2019 23:51:24 +0000
Message-ID: <75798.r335003811@nixpkgs.nixlore.dev>
In-Reply-To: <75798@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#pullrequestreview-335003811
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For packages that allow configuring the building of static and shared libs separately (thus, also allow building both of them), can we used the argument names enableStatic ? false and enableShared ? true instead of a single static ? false argument?
> That makes it a lot more obvious to figure out what exactly the option does. So far in nixpkgs, the semantics of just static is quite inconsistent: For some packages it additionally enables static libs, for some others it turns off shared libs and builds only static, and for a few (like zlib) it puts static libs into a separate .static output.

> For the few packages that (usually for not-so-great reasons / bad upstream packaging reasons) allow only static XOR shared libs, could you point that out with a comment?

In my opinion it is the other way around. Allowing the option to build static and shared libs in the same build tree is handing a foot gun to the libraries users. Upstream projects often do it anyway to either be more flexible in their development or for packaging for traditional distributions where everything goes to `/usr/lib` and the packager has no information about how the library will be used. But in nixpkgs exactly that information is available through that option, and with that any reason to put both into a build is gone. 

Consequently, I think `static` is the correct name for that option and it would be better to change the existing packages that currently use a different interpretation for `static`.
