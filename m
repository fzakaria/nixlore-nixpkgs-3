From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generate more symlinks for '.so'-files
Date: Fri, 26 May 2017 09:22:58 +0000
Message-ID: <26086.c304235047@nixpkgs.nixlore.dev>
In-Reply-To: <26086@nixpkgs.nixlore.dev>
References: <26086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26086#issuecomment-304235047
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see no real reason against (e.g. what it could break), but I'm really unlikely to create a "fix" myself.

My view is that, say for libbz2, the soname is libbz2.so.1, determining ABI compatibility.  If a package tries to probe for a longer prefix, I see little to be gained, as that soname is supposed to link to the "newest" version with .1 ABI.  (At least in the *rare* case when you actually see multiple libs at once that provide  libbz2.so.1-compatible ABI.)
