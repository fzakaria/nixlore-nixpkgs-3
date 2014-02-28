From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] grsecurity improvements
Date: Fri, 28 Feb 2014 16:37:00 +0000
Message-ID: <1187.c36368901@nixpkgs.nixlore.dev>
In-Reply-To: <1187@nixpkgs.nixlore.dev>
References: <1187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1187#issuecomment-36368901
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've converted the paxmark function to a stdenv hook, as @edolstra suggested.

I'm much happier with the result... as @vcunat mentioned, paxmark only adds a few tens of kilobytes to stdenv, but on the other hand, the changes to the derivations needing PaX marking are simpler... :-) In particular, there's no need to pass down the PaX marking command from the derivation down to the builder, you can just call `paxmark` directly from the builder.

I guess the only remaining issue is fixing the mesa problem, which I hope @vcunat can work on sometime soon.

Thanks!
