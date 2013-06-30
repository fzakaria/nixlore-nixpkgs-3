From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subversion: fix build on darwin
Date: Sun, 30 Jun 2013 07:20:22 +0000
Message-ID: <694.c20243425@nixpkgs.nixlore.dev>
In-Reply-To: <694@nixpkgs.nixlore.dev>
References: <694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/694#issuecomment-20243425
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This `-no-cpp-precomp` option seems to be a frequent problem. I found it's been useless for a long time (on darwin), e.g. see http://bugzil.la/409224. Therefore the correct solution is _not to use_ this flag.

AFAIK our version of gcc is much newer and likely to give better results (atop of better purity). Probably the easiest way is to delete usages of this flag. IMO it's enough to run `substituteInPlace ./configure --replace -no-cpp-precomp ""` in preConfigure phase. Maybe running autoreconf would be another way, I'm not sure.
