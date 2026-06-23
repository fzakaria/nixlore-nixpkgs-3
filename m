From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx basicAuth should let users input hashes as passwords
Date: Tue, 23 Jun 2026 17:29:23 +0000
Message-ID: <29771.c4781793395@nixpkgs.nixlore.dev>
In-Reply-To: <29771@nixpkgs.nixlore.dev>
References: <29771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29771#issuecomment-4781793395
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolved by `basicAuthFile` (#38539): point it at an out-of-store `htpasswd -B` file (e.g. via agenix/sops-nix). Accepting hashes inline in `basicAuth` wouldn't help — they'd still land in the world-readable Nix store, where they're offline-crackable.

Assisted-by: claude-code with claude-opus-4-8[1m]-high
