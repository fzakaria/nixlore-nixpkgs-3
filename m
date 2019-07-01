From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: add mkUnset, mkOverrideUnset
Date: Mon, 01 Jul 2019 21:44:35 +0000
Message-ID: <63553.c507437276@nixpkgs.nixlore.dev>
In-Reply-To: <63553@nixpkgs.nixlore.dev>
References: <63553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63553#issuecomment-507437276
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil, there's also things like `systemd.services.*.unitConfig.*`, which, once set, can't be individually removed without clobbering the entire `unitConfig` (you can set them individually to `null`, but that still leaves an empty `Foo=` line in the generated unit file). I suspect `.enable` wouldn't be a palatable way to handle individual `unitConfig` entries. I wonder if this pattern—using an attrset of configuration options in which an absent attribute induces a different outcome than an attribute that is present with some neutral value—appears elsewhere in nixpkgs... if not, maybe this is just an edge case.

> One thing I'd like to see for this is a test in `nixpkgs/lib/tests` though.

Ah, that's where they live! Yes, I'll gladly do that.
