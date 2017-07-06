From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "i3: add `configFile` to enable cutom configuration locations"
Date: Thu, 06 Jul 2017 23:39:34 +0000
Message-ID: <27046.c313548252@nixpkgs.nixlore.dev>
In-Reply-To: <27046@nixpkgs.nixlore.dev>
References: <27046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27046#issuecomment-313548252
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because i3 is looking at a mutable path, and the config is written to an etc path, a rebuild updates the config in /etc, and mod-shift-p reloads it without a restart.

I reached out to a few other people to get their feeling on this PR, to see if I'm deviating from the norms of nixpkgs. They've all agreed that this PR should be reverted.

NixOS concerns itself primarily with configuration and service management, and nixpkgs users wanting to manage system services should likely look elsewhere (like NixOS :)) for that support.
