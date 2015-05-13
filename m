From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin can't unpack nghttp2-0.7.13.tar.xz because there's no xz in stdenv
Date: Wed, 13 May 2015 17:06:25 +0000
Message-ID: <7825.c101748345@nixpkgs.nixlore.dev>
In-Reply-To: <7825@nixpkgs.nixlore.dev>
References: <7825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7825#issuecomment-101748345
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it's optional but used in all the curl builds now as it provides
support for fetching over http2.

On Wed, May 13, 2015, 10:03 William Kennington william@wkennington.com
wrote:

> It's used to build curl with http2 support. We can switch it to tar.bz2
> for now, but the bootstrap phases should really support xz as applications
> have been moving to xz almost exclusively.
> 
> On Wed, May 13, 2015, 10:01 Vladimír Čunát notifications@github.com
> wrote:
> 
> > @copumpkin https://github.com/copumpkin: early phases? Why is nghttp2
> > needed during bootstrapping?
> > 
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/issues/7825#issuecomment-101747299.
