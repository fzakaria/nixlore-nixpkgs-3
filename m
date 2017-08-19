From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wine seems not to build in parallel
Date: Sat, 19 Aug 2017 14:26:34 +0000
Message-ID: <28405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28405
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I gather from `nix-instantiate --eval '<nixpkgs>' -A wine.enableParallelBuilding` outputting `true` that wine should build in parallel. However, it does not seem to do so. This is a bit of an annoyance as it takes very long to build.

### Steps to reproduce
`nix-build -j9 '<nixpkgs>' -A wine --check` and in another terminal `watch pgrep -a gcc` — there only ever seems to be one process running.

## Technical details

- System: 17.03.1700.51a83266d1 (Gorilla)
- Nix version: nix-env (Nix) 1.11.13
- Nixpkgs version: "17.03.1700.51a83266d1"
- Sandboxing enabled:  true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28405
