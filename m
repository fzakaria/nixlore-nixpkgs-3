From: "motoki317" <motoki317@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc/release-notes: add google-genai 3 breaking changes
Date: Mon, 14 Dec 2026 05:13:11 +0000
Message-ID: <602187.patch.bd8e88cf5492@nixpkgs.nixlore.dev>
In-Reply-To: <602187@nixpkgs.nixlore.dev>
References: <602187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602187/commits/bd8e88cf5492c7d19c257a861a9f384e24635861
X-GitHub-Login: motoki317
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Anthropic Claude Opus 5.5)
---
 doc/release-notes/rl-2705.section.md | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 7e52b8e94f50..36229f23e918 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -60,6 +60,11 @@
 - `python3Packages.icalendar` 7.3.2 parses strings passed to `Component.from_ical()` as calendar data. To read a file, pass a `pathlib.Path` object.
   See the [upstream changelog](https://github.com/PyCalendar/icalendar/blob/v7.3.2/CHANGES.rst#731-2026-11-20).
 
+- `python3Packages.google-genai` has been updated from 2.33.0 to 3.9.0, which contains breaking changes.
+  Clients of the Gemini Developer API now default to API version `v1` instead of `v1beta`. The Live API, context caching and some model aliases, such as `gemini-flash-latest`, are only available on `v1beta`; set `GOOGLE_GENAI_API_VERSION=beta` to restore the previous default.
+  The default HTTP client is now `httpx2` instead of `httpx`.
+  See the [upstream release notes](https://github.com/googleapis/python-genai/releases/tag/v3.0.0).
+
 - `python3Packages.dmgbuild` has been updated from 1.6.7 to 2.0.0 and replaces `hdiutil` with `diskutil`, requiring macOS 14 or later.
   The default format changed from `UDBZ` to `ULFO`, `UDRW` is replaced by `RAW`, `compression_level` is ignored, and `license` is deprecated.
   See the [upstream release notes](https://github.com/dmgbuild/dmgbuild/releases/tag/v2.0.0) for all breaking changes.
