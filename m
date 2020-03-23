From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: move .dll.a* outputs to $lib
Date: Mon, 23 Mar 2020 21:17:02 +0000
Message-ID: <83181.c602860767@nixpkgs.nixlore.dev>
In-Reply-To: <83181@nixpkgs.nixlore.dev>
References: <83181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83181#issuecomment-602860767
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand how this used to work. `cc_solib` used to point to `$lib`, while it now points to `$lib/$targetConfig`. The `.dll.a` files were never located in `$lib`, so I don't understand why changing `cc_solib` suddenly causes the toolchain to try to find them in `$lib/$targetConfig`.

Before we weren't moving $out/$targetConfig at all right? My assumption is that something referenced in there is getting patched to look for some .dll.a.

> Also, aren't `.dll.a` files static libraries, in which case they don't really belong in `$lib`?

I think they might be just archives of multiple dll's. It looks like they are referenced in the .la files.
