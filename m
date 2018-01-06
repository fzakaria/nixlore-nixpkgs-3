From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sharutils: don't hardcode AR
Date: Sat, 06 Jan 2018 16:55:26 +0000
Message-ID: <33482.c355759780@nixpkgs.nixlore.dev>
In-Reply-To: <33482@nixpkgs.nixlore.dev>
References: <33482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33482#issuecomment-355759780
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's the prefixed 'ar', for example when using the `raspberryPi` cross 'example', it's: `armv6l-unknown-linux-gnueabihf-ar`.

Same as using `$CC` these days instead of `cc`.

Functionality-wise I'm not honestly sure what `ar` does differently for different platforms, at least in practice.  The problem being fixed here is that naked `ar` doesn't exist on PATH when cross-compiling (and if it did, it'd be the 'wrong' one).
