From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ffmpeg: improve cross platform support & fix licensing issues, resolves #7013
Date: Sat, 28 Mar 2015 13:39:02 +0000
Message-ID: <7047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7047
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Removed asserts for (l)gpl & (l)gpl3 making it easier to enable
  and disable all (l)gpl & (l)gpl3 portions
- Fix build inputs so that nonfree software isn't pulled in when building ffmpeg
- Fix compiler on systems with clang
- Disable libraries that fail on darwin until they can be fixed
- Fix linux only build inputs so that they aren't pulled in on other platforms
- Fix optional build inputs
- Opencv causes circular dependency issues so it is disabled until it can be resolved

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7047
base-commit: 7e0bde1e7bb52cd8ec5e282c38c691fa4c757bac
