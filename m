From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Handle -nostdinc++ properly in cc-wrapper.sh
Date: Tue, 16 Aug 2016 14:38:19 +0000
Message-ID: <17769.c240122145@nixpkgs.nixlore.dev>
In-Reply-To: <17769@nixpkgs.nixlore.dev>
References: <17769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17769#issuecomment-240122145
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haha I have a very similar patch locally, @abbradar although I don't handle `-nostdinc`.  Can confirm works great for fixing libc++abi build at least in my non-darwin local tree,

If we're looking to accept the patch I'd suggest not intercepting "-nostdinc" unless we handle it's primary use: removing libc/etc paths from header search.  Offhand I'm not sure whether it removes C++ headers from search path or not, I'd guess it does but would have to check :).
