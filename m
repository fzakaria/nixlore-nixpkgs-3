From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `systemd.service.*.path` overrides `$PATH` from the systemd service manager environment
Date: Thu, 31 Dec 2026 16:10:08 +0000
Message-ID: <609883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/609883
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting the env var in the service overrides it whole. This was unexpected to me and there isn't really a way to append/prepend.

This happened in the context of a systemd user service which requires something from my user's `PATH`, which is set from the global systemd service manager env.

I could not think of a trivial way to do this generically from the "outside". The best option I could think of would be to `makeWrapper` the `ExecStart` in the systemd.service implementation if `path` is set.  
If you really needed to override rather than prepend `$PATH`, you could still do so manually using `environment.PATH`.

cc @NixOS/systemd

---
GitHub: https://github.com/NixOS/nixpkgs/issues/609883
