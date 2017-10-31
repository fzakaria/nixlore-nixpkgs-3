From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "fetchzip and friends: Set "name" to "source" by default"
Date: Tue, 31 Oct 2017 08:22:56 +0000
Message-ID: <31004.c340691938@nixpkgs.nixlore.dev>
In-Reply-To: <31004@nixpkgs.nixlore.dev>
References: <31004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31004#issuecomment-340691938
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej I suspect you'll also get the same hash mismatch if you force a rebuild of the sources.
This sometimes happens if upstream changed something in the tarball or when the hash was updated incorrectly at some point.

```
nix-build -A hello.src --check
```
