From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] A (rough but working) way to restart systemd to activate config changes.
Date: Thu, 25 Jun 2020 07:10:17 +0000
Message-ID: <35036.c649290406@nixpkgs.nixlore.dev>
In-Reply-To: <35036@nixpkgs.nixlore.dev>
References: <35036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35036#issuecomment-649290406
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hah, that's an old one. I just checked and we didn't use this patch in production as I wanted to get the upstream discussion done first, so I can't tell whether this causes continuous superfluous restarts. However, daemon-reexec isn't something that usually is a problem and this really only depends on how often you run activate on your system. We even usually run daemon-reexec gratuitously if systemd chokes on itself ... ;)
