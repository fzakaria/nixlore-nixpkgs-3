From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: package xonedo and consider migrating from xone + xpad-noone
Date: Tue, 22 Dec 2026 20:17:15 +0000
Message-ID: <576408.c7966189967@nixpkgs.nixlore.dev>
In-Reply-To: <576408@nixpkgs.nixlore.dev>
References: <576408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576408#issuecomment-7966189967
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 to allowing users to avoid blacklisting the upstream Linux `xpad` driver.

Mainline `xpad` already covers most wired use cases, and staying on it avoids needing extra out-of-tree forks like `xpad-noone`.

https://github.com/dlundqvist/xone/pull/275 was just merged, which allows `xone_wired` to be omitted, so we don't need https://github.com/OpenGamingCollective/xonedo to do this, and shouldn't package it.

An option `hardware.xone.wired.enable` should be added.
