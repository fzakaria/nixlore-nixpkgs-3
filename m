From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Documenting the fact that overrideAttr doesn't work on recursive sets
Date: Mon, 20 Nov 2017 04:09:56 +0000
Message-ID: <31698.c345586841@nixpkgs.nixlore.dev>
In-Reply-To: <31698@nixpkgs.nixlore.dev>
References: <31698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31698#issuecomment-345586841
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say +1 for this note, but I have another example, which doesn't invoke creating custom attributes.

If you do `.overrideAttrs (old: { version = "x.x.x"; })` it won't trigger an error, but also won't change package version, name and sources. You have to override both `name` and `src` to make it work (in most cases, but not all).

So, it's not something specific to "recursive sets", even `let`-binded variables used in `mkDerivation` will behave same.
