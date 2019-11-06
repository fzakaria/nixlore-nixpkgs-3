From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chromium: replace update.nix with Python impl
Date: Wed, 06 Nov 2019 21:29:35 +0000
Message-ID: <72932.r312733289@nixpkgs.nixlore.dev>
In-Reply-To: <72932@nixpkgs.nixlore.dev>
References: <72932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72932#pullrequestreview-312733289
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks a lot for this, I guess it's time to get rid of the hash collision workaround :-)

While I'd be happy to merge this right in, this unfortunately is a step backwards from the updater we have so far, so I commented on the specifics accordingly. So while it's not necessary to be a 100% in parity with the previous updater, the new updater has a few particular annoyances that I think need to be addressed.

Also, since you changed a few things in the Nix expressions of Chromium itself, let's also ping @bendlas and @ivan here.
