From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] beets: patch ffmpeg invocation in convert plugin
Date: Mon, 02 May 2016 15:22:16 +0000
Message-ID: <15165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15165
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default convert configuration invokes ffmpeg, so this patches in the
right storepaths.
It also wraps beet with ffmpeg, in order to make the user configuration
work (where the user wants to overwrite the ffmpeg invocation, but not
the executable that is called).

Tested by trying a conversion with a manual ffmpeg invocation in the user files,
and without.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15165
base-commit: f03fdb0f56be4e9bcd203be0315fd54ad50de330
