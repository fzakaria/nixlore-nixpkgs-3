From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.opentelemetry-*: 1.43.0/0.64b0 -> 1.46.2/0.66b2
Date: Tue, 29 Dec 2026 19:14:43 +0000
Message-ID: <585167.c8196907204@nixpkgs.nixlore.dev>
In-Reply-To: <585167@nixpkgs.nixlore.dev>
References: <585167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585167#issuecomment-8196907204
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229191443.Fz0q2z8JHHh3zA2uAqekSQ9ZRR5d6tiat9G6-pFtiHk@z>

The cyclic dependency is caused by `mocket` being used for OTEL tests. `opentelemetry-api` already moves tests to `passthru` to fix this, and the newly introduced packages & dependencies will need two similar fixes to break the cycle.

It might be cleaner to instead move the tests to passthrough in `mocket` instead, and keep the OTEL packages `passthru`-free, but I don't want to include that refactor here, so I'll instead move the OTEL tests to `passthru` here.
