From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elfutils-0.176 is broken on musl
Date: Sat, 14 Sep 2019 01:42:13 +0000
Message-ID: <68699.c531435058@nixpkgs.nixlore.dev>
In-Reply-To: <68699@nixpkgs.nixlore.dev>
References: <68699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68699#issuecomment-531435058
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

argp is just one of the problems for elfutils+musl, unfortunately .  Look at what various musl distributions do to handle this, such as void, alpine, adelie.  We have argp-standalone already, but looks like we don't use it w/elfutils ( easy to fix, see 753a8b0f2a807f9f2dd9bfa84492244315d931f0 ) -- didn't make sense to just add that when the build fails until we pull in obstack and fts too, and possibly some patches.  Here's void: https://github.com/void-linux/void-packages/tree/master/srcpkgs/elfutils

FTS should be available already, but we don't have obstack ...

Is this something that gets linked in, or does GHC need the tools at build-time? Might be better to just build this with glibc (I think obstack often used is basically copied out of glibc anyway, don't rem lineage of argp-standalone), dunno.
