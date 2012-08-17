From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] chromium: Improve update script and update to latest versions.
Date: Fri, 17 Aug 2012 11:01:40 +0000
Message-ID: <108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, we had a single hash of the whole version response from omahaproxy.

Unfortunately the dev version is released quite frequently, so the hash is of no use at all (we could rather directly fetch rather than executing the script, because it will fetch **all** channels anyway).

This pull request adds two methods of caching:
- First of all, if a perticular version/channel is already in the previous version of the sources.nix file, don't download it again.
- And the second method is to check if the current sha256 is already downloaded and reads the corresponding sha256 from the lookup table.

So, this should really help to avoid flooding the download servers and to not stress impatient users too much.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108
base-commit: dad33bbfe5201261039743507e2e38401dc1c450
