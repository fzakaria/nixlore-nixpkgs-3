From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: setuptools can fetch from PyPI
Date: Tue, 02 May 2017 06:04:00 +0000
Message-ID: <25428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25428
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

@LnL7 noticed that setuptools was able to download from PyPI.

While we tell pip not to fetch (with the `--no-index` option), setuptools can do so itself.
In the past we used a `distutils.cfg` with `allow-hosts = None` to prevent `setuptools` from fetching itself. This was [removed](https://github.com/NixOS/nixpkgs/pull/11086/files#diff-2562f94de4e4fd2ddc677187fa2e2848L69) when we started building wheels.

If this method still works we could add it back as a `buildInput`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25428
