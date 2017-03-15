From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: tests: firefox: make more comprehensive
Date: Wed, 15 Mar 2017 16:09:33 +0000
Message-ID: <23924.c286792186@nixpkgs.nixlore.dev>
In-Reply-To: <23924@nixpkgs.nixlore.dev>
References: <23924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23924#issuecomment-286792186
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No. The browser asks whether to make it the default browser with probability around 90%, the default option — we do not care which one — should not crash, and we need to close this window to be able to send events to the real browser window. If by any chance the browser does not ask to make itself the default — then space is probably interpreted as scrolling, no harm done. When we see the situation where both guesses are wrong and something bad happens, we investigate it…
