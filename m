From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] grsecurity improvements
Date: Thu, 21 Nov 2013 12:55:15 +0000
Message-ID: <1187.c28981841@nixpkgs.nixlore.dev>
In-Reply-To: <1187@nixpkgs.nixlore.dev>
References: <1187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1187#issuecomment-28981841
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I'm fine with that.

BTW, we also need to PaX mark a couple of gcc binaries for -RANDMMAP, otherwise gcc will segfault when using precompiled headers (I have a patch for this, but I'm still testing it).

Does that mean 'paxctl' will need to be included in bootstrap-tools, in order to build gcc? What if we leave it as an option, would we still need to include it in bootstrap-tools?
