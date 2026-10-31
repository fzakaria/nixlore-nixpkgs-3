From: "LashaKamadadze" <LashaKamadadze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sable-desktop: init at 26.12.3
Date: Sat, 31 Oct 2026 20:56:18 +0000
Message-ID: <573087.c6549025450@nixpkgs.nixlore.dev>
In-Reply-To: <573087@nixpkgs.nixlore.dev>
References: <573087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573087#issuecomment-6549025450
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031205618.PhNFlEW_uiRhHwWC5IqVBFi6T_N915Z-6qWRfhpgk_M@z>

Yeah, I just noticed that too. 2.2.3 dropped the cef feature entirely, so this one's stuck at 2.2.2 unless we switch over. Upstream's been shipping Electron on desktop since 2.1.0 anyway, so I think going with Electron makes more sense than trying to keep the Tauri build alive. Bonus: we wouldn't need the cef-binary bump (#571896) anymore.

I'll leave this at 2.2.2 for now so it keeps working for people using the branch, and redo it on Electron once electron_45 lands (#578912). Mind if I start from your draft? I'd add you as co-author.
