From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set TZ environment variable?
Date: Wed, 22 Feb 2017 14:27:30 +0000
Message-ID: <23053.c281683686@nixpkgs.nixlore.dev>
In-Reply-To: <23053@nixpkgs.nixlore.dev>
References: <23053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23053#issuecomment-281683686
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But if glibc only accesses `/etc/localtime` once, and the timezone changes, then systemd services will keep using the old timezone?

I was thinking that if we set TZ to point to the actual timezone file, then systemd services would be restarted if the timezone changes, which is probably what we want.

Either way, it's probably better to continue discussing this in #23078.
