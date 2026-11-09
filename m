From: "kosumic" <kosumic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2raya: 2.2.7.5 -> 2.5.18
Date: Mon, 09 Nov 2026 09:17:02 +0000
Message-ID: <553491.c6736447201@nixpkgs.nixlore.dev>
In-Reply-To: <553491@nixpkgs.nixlore.dev>
References: <553491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553491#issuecomment-6736447201
X-GitHub-Login: kosumic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109091702.Nx6FyhP4I7F7ag0cWC1ia3ZMOxeu7pqyaX9l79nxLM4@z>

What are the remaining blockers to completing this update, particularly packaging the matching `v2raya_core` and the NixOS module migration? Is this PR or #553840 the intended path forward?

nixos-unstable still packages v2rayA 2.2.7.5, while upstream is now at [2.5.13](https://github.com/v2rayA/v2rayA/releases/tag/v2.5.13). Newer upstream code includes [DNS-loop protection #1934](https://github.com/v2rayA/v2rayA/pull/1934) and [GeoIP parser memory reduction #1933](https://github.com/v2rayA/v2rayA/pull/1933), which make progress on the update valuable. The DNS-loop fix addresses the newer internal core, so it should not be treated as proof that an arbitrary memory-growth problem in the older external-core setup is fixed.

My laptop is affected by the memory bug in the nixpkgs-unstable version.

Thanks for working on the update.
