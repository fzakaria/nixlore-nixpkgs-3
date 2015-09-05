From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pass platform specific find flags for executables (needed by darwin)
Date: Sat, 05 Sep 2015 19:30:17 +0000
Message-ID: <9667.c137988335@nixpkgs.nixlore.dev>
In-Reply-To: <9667@nixpkgs.nixlore.dev>
References: <9667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9667#issuecomment-137988335
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would rather merge something like this, as sooner or later we might need it anyway.

We are likely to make a more extensive use of searching for executables somewhere in stdenv, which would make bootstrapping more difficult. For example, strip is currently run on all files, which isn't a nice approach #7166 (we might search for **executable** ones and check if they have a shebang, or something).

Besides, it will be useful on *BSD where we only have native stdenv IIRC. Once/if someone decides to revive the support, that is.
