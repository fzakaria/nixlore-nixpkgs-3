From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium: illegible PDF font rendering
Date: Tue, 16 Jun 2015 18:56:11 +0000
Message-ID: <8360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8360
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the embedded PDF reader in chromium 43, no antialiasing or subpixel rendering is being applied to fonts. This makes documents illegible except at very high zoom levels.

This behavior just appeared with the new nix packaging of chromium 43. Reverting to chromium 41 (which as of this writing is still what's appearing on the unstable channel) makes the problem go away.

All the PDFs I've looked at so far which show this problem were in Comptuer Modern Roman, generated from LaTeX sources. I haven't verified whether it extends to other fonts.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8360
