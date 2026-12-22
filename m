From: "bodharma" <bodharma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ipfs-cluster: fix Go 1.27 build and start initialization with multi-user.target
Date: Tue, 22 Dec 2026 22:31:02 +0000
Message-ID: <606178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606178
X-GitHub-Login: bodharma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refs #495691
Upstream: cockroachdb/swiss#52

```diff
- wantedBy = [ "default.target" ];
+ wantedBy = [ "multi-user.target" ];
```

## Things done

- [x] Built on `x86_64-linux` with Go 1.27.4 and 1.27.5
- [x] `nix-store --realise --check` · 34 Go packages with tests per toolchain
- [x] NixOS VM tests · `multi-user.target` (cluster API ready), `rescue.target` (no cluster initialization), both toolchains
- [x] `go-libp2p-gorpc` · `go test ./...` and streaming tests with `-race -count=3`
- [x] `TestAddOnePeerFails` and `TestClustersPeerAddInUnhealthyCluster` · 3 runs each

Debugging and independent verification: OpenAI Codex (GPT-6).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606178
base-commit: 932f18ae69a8e8874d26a5d8f5de53afd1842572
