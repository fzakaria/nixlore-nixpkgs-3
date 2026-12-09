From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre: add darwin support; calibre: add custom update script; calibre: add debtquity as maintainer
Date: Wed, 09 Dec 2026 06:24:45 +0000
Message-ID: <599133.c7542457236@nixpkgs.nixlore.dev>
In-Reply-To: <599133@nixpkgs.nixlore.dev>
References: <599133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599133#issuecomment-7542457236
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209062445.163b6WwZyrDPp8-ypnQsOlAFC6shQfJNo_WjCNMgtF4@z>

Thank you for looking into this. The main concern I have right now is just that this confuses whether the calibre itself is built from source or from upstream builds. Would it be feasible to, instead of changing the derivation depending on the platform, you add a new `calibre-bin` package that exclusively pulls from upstream builds? This makes it easier to maintain, and clearer for users what they're getting. I'd happy to be added as a maintainer to such a new package.

Edit: Would also avoid the need for a new custom update script
Edit 2: For reference, `ghostty` does this too, they can't build it on macOS with Nix, so they just have a `ghostty-bin` package which they use for macOS support.
