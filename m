From: "DarshanCode2005" <DarshanCode2005@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre-web: 0.6.27 -> 0.6.28
Date: Tue, 29 Dec 2026 08:40:19 +0000
Message-ID: <605945.c8179755299@nixpkgs.nixlore.dev>
In-Reply-To: <605945@nixpkgs.nixlore.dev>
References: <605945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605945#issuecomment-8179755299
X-GitHub-Login: DarshanCode2005
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this eligible for a backport to 26.11?

Yes. `release-26.11` still has calibre-web 0.6.27, and 0.6.28 is a patch release that fixes the authorization bypasses in #599280 (CVE-2026-142260, CVE-2026-142261, CVE-2026-142262). This is not a version only bump, though. 0.6.28 needs `flask-themes2` restored, `psutil` instead of `netifaces-plus`, and the rebased patches from this PR. 26.11 also still has the older dependency set (`bleach`, `iso-639`, `netifaces-plus`), because #600486 was not backported, so a cherry-pick of this PR will conflict and needs a manual backport.

I cannot add the "backport release-26.11" label. If a maintainer wants this on 26.11, I can open a manual backport PR.
