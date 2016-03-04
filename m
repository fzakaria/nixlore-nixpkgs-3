From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zita-resampler: compilation not deterministic
Date: Fri, 04 Mar 2016 01:04:22 +0000
Message-ID: <13662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13662
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @magnetophon,
I tried rebuilding zita-resampler with nix-build --check -A zita-resampler and I got
`error: derivation '...' may not be deterministic: output '...' differs`

I tried recompiling because both guitarix and drumgizmo (depending both on zita-resampler) are crashing on one of my systems (because of this: https://bugs.archlinux.org/task/36248) (`Illegal instruction`. I fear zita resampler is doing some kind of optimization on the system is built on).
Maybe we need to add a flag that prevents this.
Thanks, Nicolò

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13662
