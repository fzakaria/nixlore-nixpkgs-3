From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: darwin/linux fix dlopen("libjansson.so.4")
Date: Sun, 19 Aug 2018 19:05:43 +0000
Message-ID: <45324.c414148369@nixpkgs.nixlore.dev>
In-Reply-To: <45324@nixpkgs.nixlore.dev>
References: <45324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45324#issuecomment-414148369
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto I wasn't talking about the sharedLibrary helper specifically, `if ... then "dylib" else "so"`, while not as nice will do the same thing. I'm just a bit confused why there's so much discussion about something that almost looks easier to fix then revert.

Just disabling the fix on darwin wouldn't break nixops anymore, but I assume (since it builds on darwin) you could run into the same problem there.
