From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use pkg-config with split-outputs for static libs?
Date: Sun, 15 Feb 2026 09:14:18 +0000
Message-ID: <66461.c3903889896@nixpkgs.nixlore.dev>
In-Reply-To: <66461@nixpkgs.nixlore.dev>
References: <66461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66461#issuecomment-3903889896
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should probably just delete this zlip `static ` output.

I agree and I too we should just use `stdenv.hostPlatform.isStatic` and have no `static` output.

> Should this be closed by [#476830](https://github.com/NixOS/nixpkgs/pull/476830) ?

It improved the static/shared logic mess a bit, but I don't think it fully fixed this.
