From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lute: init at 1.0.0
Date: Thu, 07 May 2026 14:09:42 +0000
Message-ID: <511134.c4397855400@nixpkgs.nixlore.dev>
In-Reply-To: <511134@nixpkgs.nixlore.dev>
References: <511134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511134#issuecomment-4397855400
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260507140942.5uGVlrO62AvLk2LWUbJEjujr9AW3YsYIltZKm7teZtw@z>

I have patched the build system to link against system libraries now, which thankfully wasn't too insane. The only vendored dependencies now are uSockets, uWebSockets and Luau. A few notes:

- I chose to use OpenSSL instead of BoringSSL. Upstream only uses BoringSSL because it's easier to vendor and build, but since we have OpenSSL there's no reason not to use it instead.
- `curlFull` pulls in too much for my liking so I used `curlMinimal` and overrode it to support websockets.

Anyhow, everything builds fine, https works and Lute's very extensive test suite still pass.
