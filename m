From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv: set SSL_CERT_FILE only if it isn't already
Date: Thu, 25 Feb 2016 11:19:31 +0000
Message-ID: <13445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13445
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would fix `fetchcargo` breakage caused by it setting `SSL_CERT_FILE` in the derivation, which would later be overridden by stdenv. This is very low-priority because workaround is available (testing in progress), but sounds nice to fix.
##### Things done:
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

(Other points are removed because they are not applicable there IMHO)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13445
base-commit: 93f6af107114d90d75331e0e60e3748aad46524e
