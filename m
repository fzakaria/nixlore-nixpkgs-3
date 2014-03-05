From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add Chrome's libpdf and pepper flash binary plugins
Date: Wed, 05 Mar 2014 17:43:08 +0000
Message-ID: <1798.c36770621@nixpkgs.nixlore.dev>
In-Reply-To: <1798@nixpkgs.nixlore.dev>
References: <1798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1798#issuecomment-36770621
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized that changing the chromium wrapper in this simplistic way is not going to work, because chromium will need to be rebuilt every time we enable or disable a plugin.

I see two possible ways out of this:
- Move the chromium wrapper into its own derivation
- or simply, since chromiumWrapper ends up using the firefox wrapper anyway, we could just revert to the previous approach of adding an extraFlags parameter to the firefox wrapper and let the chromium wrapper pass the pepperFlags as the extraFlags

What do you think?
