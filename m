From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nixos/acme: switch to lego and support DNS challenge
Date: Thu, 07 Nov 2019 00:08:34 +0000
Message-ID: <63613.c550558858@nixpkgs.nixlore.dev>
In-Reply-To: <63613@nixpkgs.nixlore.dev>
References: <63613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63613#issuecomment-550558858
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@m1cr0man Your module worked for me (with one caveat, see below). The `extraFlags` parameter was very useful because I needed to generate a key of a different type.

The only problem I experienced was that the acme module in NixOS specifies `validMin` to be `30 * 24 * 3600` by default. This is interpreted as a number of *seconds* in NixOS's acme module (which was really confusing -- both me and @petabyteboy interpreted the option as being a number of *minutes* at first, due to its name), but in your module this is interpreted as a number of *days* (just like in this PR). The end result is that a new certificate was being generated every week, because the default Let's Encrypt expiration of 90 days was always less than NixOS's default 30 * 24 * 3600.

We should really think about how to integrate this module into NixOS, as the DNS challenge is an extremely useful feature.

I subscribe to @arianvp's opinion that it's not ideal to maintain two modules that almost do the same thing, but I also don't like breaking existing installations.
So perhaps having two modules (temporarily, at least?) is the way forward? Perhaps we can even deprecate the old module to give people time to migrate their configuration (if at all possible).

If we're deprecating things, I'd also vote to change the `validMin` option to some other name that doesn't deceptively imply that the unit is "minutes".
