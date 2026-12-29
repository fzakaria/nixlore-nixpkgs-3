From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.logfire: 4.41.0 -> 6.3.0, rename to logfire-sdk, update consumers
Date: Tue, 29 Dec 2026 22:56:51 +0000
Message-ID: <585287.c8202621432@nixpkgs.nixlore.dev>
In-Reply-To: <585287@nixpkgs.nixlore.dev>
References: <585287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585287#issuecomment-8202621432
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229225651.x3wN7Bars670gKL_ryNJJuqUzuG3j48iFF6XoC1786g@z>

OK so I'll attempt the following.

- Update `logfire` reverse dependencies to depend on the SDK instead
  - Test only dependencyes:
    - `fastapi`
    - `mcp`
    - `codecarbon`
  - Optional dependencies:
    - `agent-client-protocol`
    - `pydantic-ai-slim`
  - `logfire-sdk` to be standalone

Then drop `logfire` and update `logfire-sdk` to the latest version. This should also unblock #585167.
