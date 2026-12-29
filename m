From: "SimplyMao" <SimplyMao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: fix TZDIR in unit environment
Date: Tue, 29 Dec 2026 18:14:52 +0000
Message-ID: <608807.r6549323319@nixpkgs.nixlore.dev>
In-Reply-To: <608807@nixpkgs.nixlore.dev>
References: <608807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608807#pullrequestreview-6549323319
X-GitHub-Login: SimplyMao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I reproduced the issue on my system: niri was setting TZDIR to the Nix store path, while my user manager had /etc/zoneinfo.

The fix should allow niri to inherit TZDIR=/etc/zoneinfo instead.

I tested the behaviour using Flatpak 1.18.6 in an isolated environment with a small dummy app. With the Nix store path, the app reported UTC. With /etc/zoneinfo, it correctly reported Europe/Stockholm (CET).

Thanks for the fix!

I also have two small PRs open: #608972 (oo7, which edits the same file) and #608951 (dinit).

Reviewed-by: SimplyMao <SimplyMao@users.noreply.github.com>
