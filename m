From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: allow unsigned addons and sideloading by default
Date: Tue, 22 Dec 2026 04:44:07 +0000
Message-ID: <594417.c7937400247@nixpkgs.nixlore.dev>
In-Reply-To: <594417@nixpkgs.nixlore.dev>
References: <594417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594417#issuecomment-7937400247
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@whispersofthedawn That's a good question. Reading through [the distribution policy](https://www.mozilla.org/en-US/foundation/trademarks/distribution-policy/), this change does not affect Firefox's default behavior and does not seem to fall under any of the categories explicitly listed as requiring Mozilla's prior written permission (namely, it does not change source files, change installer files, change the home page/bookmarks, change file locations, add extensions or addons, or install themes).

My interpretation of the above is that it is fine to build Firefox with any supported build flags and still call it Firefox, so the only changes needing approval are actual patches. There seems to be significant precedent for this interpretation in nixpkgs. Here are some previous changes to Firefox build flags with no publicly recorded approval from Mozilla:
- Adding native Wayland support (#55119)
- Changing crash-reporting defaults (#171900)
- Disabling WebRTC and crash reporting (#223921)
- Disabling jemalloc (#146784)
- Tweaking LTO (#99922, #366901, #223921)

Unlike this PR, all of the above actually affected Firefox's default behavior and so would seem more significant/likely to require approval.
