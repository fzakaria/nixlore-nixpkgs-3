From: "mikedlr" <mikedlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env uses a ton of memory
Date: Wed, 20 Aug 2025 14:31:12 +0000
Message-ID: <38635.c3206671115@nixpkgs.nixlore.dev>
In-Reply-To: <38635@nixpkgs.nixlore.dev>
References: <38635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38635#issuecomment-3206671115
X-GitHub-Login: mikedlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that running like this

    systemd-run --scope --property=MemoryLimit=10000M  nix-env -qa  

stops bad side effects like locking up the system and killing the terminal it's running in. The process itself still gets killed sometimes but works the second time. It may also reduce the actual memory usage, possibly by forcing garbage collection to happy earlier? Alternative commands still seems like a better workaround.
