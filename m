From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Mon, 18 Feb 2019 08:31:08 +0000
Message-ID: <50891.c464634794@nixpkgs.nixlore.dev>
In-Reply-To: <50891@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#issuecomment-464634794
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, personally I'm not convinced this representation of DNS RRs is a good approach.  I believe the zonefile format is nice &ndash; to write by hand, easy to generate from whatever tools you like (including nix), and you can run a checker inside a derivation on it (e.g. load it into a server) &ndash; I see little motivation for such checks to be evaluation-time.  Also it's been widely understood for decades.

EDIT: hmm, perhaps for some kinds of use cases, like overriding particular RRs :thinking:

Still, I'm not tidnydns kind of person anyway, so I'll probably just leave the above comment here and not interfere anymore :-)  _I do DNS for [job](https://knot-resolver.cz), though I'm on the resolver side._
