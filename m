From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python wrappers broken on staging
Date: Sun, 30 Jul 2017 06:30:19 +0000
Message-ID: <27760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27760
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The Python wrappers do not contain `PATH` or `PYTHONPATH` and therefore do not function. Programs do often appear to function because the wrappers aren't tested during the build.

An exception is `diffoscope` where I noticed it. Currently `diffoscope` uses `pythonPath` but `PYTHONPATH` in the wrapper was empty.
https://github.com/NixOS/nixpkgs/commit/91dc81156647c5d28e77dfd20d5c2f4b7253c742

## Technical details

- Nixpkgs staging at 20b8e4b4cfc8881fd00c400e7def97e71b800010

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27760
