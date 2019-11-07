From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: Introduce lazyAttrsOf
Date: Thu, 07 Nov 2019 13:48:31 +0000
Message-ID: <70138.r313348682@nixpkgs.nixlore.dev>
In-Reply-To: <70138@nixpkgs.nixlore.dev>
References: <70138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70138#pullrequestreview-313348682
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The documentation should point out that the type checking of all attributes still happens.
In my implementation for example it doesn't check the attributes, because my goal was to improve performance.

To replicate that behavior we could add type functions `unchecked` and `lazyChecked` which wrap a type to disable the check or run it before returning the value. That way you can have `attrsOf (lazyChecked package)` to prevent instantiating some packages if you don't need them, but still want to prevent non-package things from being *used* there.
These functions don't need to block this pr though.
