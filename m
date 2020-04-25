From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rustc: 1.42.0 -> 1.43.0
Date: Sat, 25 Apr 2020 12:02:34 +0000
Message-ID: <85997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85997
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kept 1.42 around for Thunderbird.

i686-apple-darwin is no longer supported upstream.  We could still
support building it, for this one release, since we have the binary
for the previous release, (or bootstrap it for future releases from
Rust 1.42,) but since this release is the one that drops support, I
think it makes sense to do it now.  (And probably nobody is using it
anyway.)

I’ve built fd and Thunderbird (with previous Rust) on x86_64. I haven’t been able to try Firefox because of #84283.

So this means I’ll need some help:
- [ ] Test whether Firefox builds on x86_64-linux.
- [ ] Test whether fd builds on x86_64-darwin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85997
base-commit: bb10352242dceb863069797bb92131944b0ac62f
