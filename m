From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost 1.53 multithreaded
Date: Sat, 27 Jul 2013 22:30:44 +0000
Message-ID: <784.c21673698@nixpkgs.nixlore.dev>
In-Reply-To: <784@nixpkgs.nixlore.dev>
References: <784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/784#issuecomment-21673698
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should symlink the appropriately-patterned names?

On Jul 27, 2013, at 17:37, viric notifications@github.com wrote:

> On Sat, Jul 27, 2013 at 01:00:21PM -0700, Stewart Mackenzie wrote:
> 
> > after using cmake and passing in the Boost_INCLUDEDIR and BOOST_LIBRARYDIR the debug output complains that the boost libs needed are not found, despite the LIBRARYDIR being correct. I recall building boost by the jam method and it generating a number of different files for one item (say threading) they had different appended bits. whereas these nix builds don't seem to conform. 
> > 
> > please try build github.com/mozart/mozart2 I'd love to know how you can get that to build
> 
> Maybe this package has a bad check for boost.
> 
> Boost can be installed so the libs have a pattern in the lib name showing how it
> is built ("-gd-mt-gcc48-..."), or without any pattern at all. We use the last
> approach; maybe your package expects boost installed with the pattern?
> 
> Because I'm also quite sure we build them with mt.
> —
> Reply to this email directly or view it on GitHub.
