From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.timezone: set TZ to :/etc/localtime
Date: Wed, 22 Feb 2017 14:53:22 +0000
Message-ID: <23078.c281691209@nixpkgs.nixlore.dev>
In-Reply-To: <23078@nixpkgs.nixlore.dev>
References: <23078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23078#issuecomment-281691209
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I believe `TZDIR` still needs to be set, because someone (either in their user environment or in a systemd service) may override `TZ` to be something like `Europe/London`, and in that case glibc must able to locate the time zone data correctly in NixOS, rather than assume the time zone data is in `/usr/share` (the default). This is issue #2447.

So I think we should keep the `TZDIR` definition (which this PR currently does).
