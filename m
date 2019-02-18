From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [help] chromium with source from different fork
Date: Mon, 18 Feb 2019 20:14:35 +0000
Message-ID: <56016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56016
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Hi. I need some help.

I'm modifying the Chromium package definition:
* enabling `use_vaapi=true` on newer 73+ builds to enable video accelerated playback
* enabling `use_ozone` and friends to get Wayland enabled builds

However, using both at the same time is broken in Chromium upstream and is resolved by a patch that is currently in a tagged igalia release (corresponding to the 74.x dev channel release)

My only remaining issue is that the nixpkgs chromium definition is rather complicated and it doesn't seem trivial to point to another chromium mirror. If I replace the entire `src` attribute, the build fails because Chromium's special `.DEPS.git` file isn't handled and some third_party repos are then missing.

Can someone help me figure out how to build Chromium from another fork? I'm okay with carrying some patches on nixpkgs for a while, though my goal is to get these changes upstreamed, even if they're not enabled by default.

cc: @bendlas @aszlig from a quick peek at git log and @volth since I've seen PRs in this area previously

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56016
