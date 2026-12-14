From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: 2026.12.1 -> 2026.12.2
Date: Mon, 14 Dec 2026 14:33:58 +0000
Message-ID: <600547.c7702536222@nixpkgs.nixlore.dev>
In-Reply-To: <600547@nixpkgs.nixlore.dev>
References: <600547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600547#issuecomment-7702536222
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214143358.g27eZeo_odE3PwivG2UObQeyWPd_jrbrspO9plLckmE@z>

We've fixed the security issue around orjson for 26.11 and if you depend on the `cloud` integration the only suggestion we'll support is to [track home-assistant from unstable](https://wiki.nixos.org/wiki/Home_Assistant#Tracking_the_latest_release). Many people on the [NixOS Homeautomation](https://matrix.to/#/%23homeautomation:nixos.org) room on Matrix run with that setup successfully. It also ensures your integrations keep working with most online services, when they inevitably change.

---

> Um what? A CVE fix will not be backported to a supported release that came out just this month? Excuse me?

The CVE is for orjson, not for Home Assistant.

> That is correct but Home Assistant should be updated, this same thing happened with Immich, I disagreed with the process then and I'll disagree with the process this time as well.

Can't, won't. Too much breakage. Immich by comparison is fairly self-contained.

> Failing to backport this to 26.11 is going to cause a lot of people to lose remote access:

Selectively [tracking home-assistant from nixos-unstable](https://wiki.nixos.org/wiki/Home_Assistant#Tracking_the_latest_release) is the only way you're going to get the latest Home Assistant releases.

> Why does this PR add meteorjson and meteorjson-orjson alongside the original orjson package? Shouldn't they replace orjson (especially the latter)?

We added meteorjson here for compat with Home Assistant. We've dealt with orjson in #600461 and #601514 respectively.
