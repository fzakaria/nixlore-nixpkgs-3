From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] retroarch: 1.22.2 -> 1.22.2-unstable-2026-12-28, add darwin support
Date: Tue, 29 Dec 2026 10:07:19 +0000
Message-ID: <608778.c8181914604@nixpkgs.nixlore.dev>
In-Reply-To: <608778@nixpkgs.nixlore.dev>
References: <608778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608778#issuecomment-8181914604
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229100719.VcsTAvBqqNvftWc7F_KutFUu55sLUFL2ZndiwGaH8Iw@z>

> Thanks, built this on an x86_64 AWS host and ran the two NixOS tests, both pass. `kodi-retroarch-advanced-launchers` breaks though, it's still looking for `bin/retroarch-<core>`. Needs `includeRetroArch = true` on its cores.

Good catch, thank you for the review! I missed that one because it builds with an empty core list by default. I included the fix.
