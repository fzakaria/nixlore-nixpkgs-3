From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: browserpass does not taltk to firefox 57
Date: Thu, 05 Apr 2018 20:22:01 +0000
Message-ID: <33748.c379064430@nixpkgs.nixlore.dev>
In-Reply-To: <33748@nixpkgs.nixlore.dev>
References: <33748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33748#issuecomment-379064430
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok,I've got it working and did some research.

The first issue I've had which was really odd to me was that I had the wrong firefox extension, it has been working before. The only thing I can assume made it that way is that they released a separate extension when it became webextensions or something. But that doesn't make very much sense to me since the button was there in the browser.

So my first step to get this to work in firefox again was to remove the old one and install this one: https://addons.mozilla.org/en-US/firefox/addon/browserpass-ce/ (link is in README of browserpass github page).

I've also not managed to get it to work (in firefox) with the service for browserpass (`programs.browserpass.enable = true;`). But it works using the home-manager's option `programs.browserpass.enable = true;` which symlinks the same json-file to the home-directory instead of the firefox store path.
