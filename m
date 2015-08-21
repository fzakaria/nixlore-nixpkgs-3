From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Splitting Calligra Suite into multiple packages
Date: Fri, 21 Aug 2015 08:35:11 +0000
Message-ID: <9238.c133331406@nixpkgs.nixlore.dev>
In-Reply-To: <9238@nixpkgs.nixlore.dev>
References: <9238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9238#issuecomment-133331406
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The calligra apps share various libs and other stuff. If we just build apps one by one like this, the libs will be re-built (and take space) for each separately. It would be better to split away the shared dependencies into other separate derivations; an example of factoring the suite can be [seen in Debian](https://packages.debian.org/source/stretch/calligra).

I understand such splitting might take quite some work, depending on whether these shared libs will be detected when added into build inputs, so that step can be done later if you prefer. Just note that for someone using may calligra parts the solution-in-progress might be significantly worse than the current one. In Debian the shared calligra-libs take ~25 MB and calligra-data ~4 MB.

The internal dependencies seem relatively readable in `<source root>/CalligraProducts.cmake`.
