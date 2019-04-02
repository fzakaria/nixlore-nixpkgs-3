From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use a NixOS module for generating the gdk-pixbuf loaders cache.
Date: Tue, 02 Apr 2019 19:12:35 +0000
Message-ID: <42562.c479154158@nixpkgs.nixlore.dev>
In-Reply-To: <42562@nixpkgs.nixlore.dev>
References: <42562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42562#issuecomment-479154158
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main issue with the variables is that they are problematic even on the same architecture. QT is [notorious](https://github.com/NixOS/nixpkgs/issues/37864) for this issue.

There is simply no guarantee that the variable will not crash your system. Projects like GStreamer solve it by maintaining a stable ABI and gdk_pixbuf did the same but  it [still broke](https://github.com/NixOS/nixpkgs/issues/54278) when a bug was fixed in 2.38.

I do not think anybody ever considered multiarch, I certainly did not. Perhaps we could patch `gdk_pixbuf` to parse the elf files and skip them when they are different architecture but since this is such a niche issue I recommend just wrapping the 32 bit apps with their own loader variables.

> I don't get your point about filtering, if we don't want it, we don't set it (but reintroduce the bugs that it fixed).

Yes that is what I meant.
