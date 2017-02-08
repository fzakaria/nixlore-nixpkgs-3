From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add setup-hook to fix darwin frameworks
Date: Wed, 08 Feb 2017 21:33:08 +0000
Message-ID: <22571.c278468443@nixpkgs.nixlore.dev>
In-Reply-To: <22571@nixpkgs.nixlore.dev>
References: <22571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22571#issuecomment-278468443
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand how this works. A big flavor of issue is:

1. Package A gets built against pure CF and works just fine on its own
2. Package B depends on A and gets built against an impure framework that depends on `/System/Library/Frameworks/CoreFoundation.framework`

Now, if data gets passed inside B from A to the impure framework, you'll get a segfault.

So my question: would this build hook get applied to A, B or both?  If it's just B, I don't think it'll fix things. If it's both, it will, but that's equivalent to just making pure CF into an impure symlink. Just A isn't a particularly meaningful option 😄

The reason I keep suggesting `DYLD_LIBRARY/FRAMEWORK_PATH` is that it gives B an opportunity to override A's decision, without messing with A's files (which by that point are immutable in the store).
