From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.opentelemetry-*: 1.43.0/0.64b0 -> 1.46.2/0.66b2
Date: Tue, 29 Dec 2026 16:57:52 +0000
Message-ID: <585167.c8193087720@nixpkgs.nixlore.dev>
In-Reply-To: <585167@nixpkgs.nixlore.dev>
References: <585167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585167#issuecomment-8193087720
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229165752.9HVsLsymdb1_nZuAqiuS-F7HhQMbqH6lK1bkHovhmqc@z>

Looks like a full rebuild of `.#python3Packages.opentelemetry-api.passthru.tests.opentelemetry-api` is below ~400 packages now, which is manageable. Times 3 for all 3 active Python versions, minus 3.16, which is still fine.

Hunting down reverse dependencies that might need relaxing could be tough, and that is where a full build would be useful, but is still very expensive.
