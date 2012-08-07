From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] Preparing for GStreamer 1.0
Date: Tue, 07 Aug 2012 10:32:24 +0000
Message-ID: <90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually more like a "test request" rather than a pull request, as GStreamer 1.0 isn't released yet (their release schedule is set to the end of this year). So please **do not merge this branch into master** until everything is ported!

Currently, the branch is using GStreamer 0.11.x, which already is API version 1.0 (and is final, thus gets only minor changes if absolutely necessary). Projects using the pre-1.0 API are encouraged by upstream to port their software to API version 1.0.

The original reasoning behind this branch was to get rid of the gst-ffmpeg dependency on ffmpeg 0.10 (see c6a2a1f, 05831d3, d9f08cf and fe42f8a which were reverted in bf4c4d7, 605f9be, bb8ac70 and 63b257e due to the fact that it broke build dependencies, mainly `gst-ffmpeg`), however updating GStreamer turned out to be a lot more work, hence this branch.

For more information about the whole GStreamer 1.0 porting, please have a look at https://wiki.ubuntu.com/Novacut/GStreamer1.0

**This branch will be rebased frequently on latest master, so be prepared for history to be rewritten**

---
GitHub: https://github.com/NixOS/nixpkgs/pull/90
base-commit: a9da133fdadf212b055c63e0b9f377f564775943
