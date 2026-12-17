From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_26: 26.15.0 -> 26.15.1
Date: Thu, 17 Dec 2026 22:05:11 +0000
Message-ID: <603772.c7822644741@nixpkgs.nixlore.dev>
In-Reply-To: <603772@nixpkgs.nixlore.dev>
References: <603772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603772#issuecomment-7822644741
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217220511.O4Ovg4WSeuJ1Po_GvW1lcLlCnLzEN824GjVgDSh0aIw@z>

I wonder if the same failures appear on the Hydra-built binary. Could you try running `nix-shell -p gnutar python3 nodejs-slim_26 --run 'tar -xJf "$(nix-build --no-out-link -A nodejs-slim_26.src)" --wildcards "*/test" "*/tools" && cd node-v26.* && tools/test.py --repeat 99 --shell "$(command -v node)" parallel/test-inspector-ip-detection parallel/test-dgram-udp6-link-local-address'; rm -r node-v26.*` and report? We might want take this to a separate issue if we want to keep investigating that
