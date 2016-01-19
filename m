From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Replace /usr/bin/env with env-friendly
Date: Tue, 19 Jan 2016 12:42:28 +0000
Message-ID: <12474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12474
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/usr/bin/env` never ends up in PATH, and is only used for shebang lines, which permit passing only a single argument (the executable) to env, and definitely don't require full GNU coreutils `env(1)`.
This replaces it with a minimal, small (21K) statically-linked binary.

(I expect this change to be somewhat controversial, but I'd rather have the discussion around a PR with actual working code, so here it is)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12474
base-commit: c860e27ef22e29a19aac205942223b8dfefe90ce
