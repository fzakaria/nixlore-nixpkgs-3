From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Move backwards-compatible yet cross-unsafe mkDerivation behavior behind a single switch
Date: Fri, 02 Mar 2018 14:55:07 +0000
Message-ID: <36219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36219
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During a native build, `stdenv` has some behaviors that are inappropriate from a cross-compilation perspective yet were kept to reduce churn and increase compatibility (e.g. packages in `buildInputs` being in `PATH` during the build). We should have these "cheats" behind a single flag so we can easily track (ideally in CI) how much we need to fix before we can disable it altogether.

Action item from #35543

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36219
