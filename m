From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Always enable OpenSSL plugin for StrongSwan.
Date: Tue, 17 Oct 2017 02:38:59 +0000
Message-ID: <30494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30494
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NIST elliptic curve groups (ecp192 etc.) are only available if the OpenSSL plugin is enabled, and these groups are currently the only EC groups supported on iOS and macOS devices, so it's likely that many StrongSwan users will want these curves to be enabled by default.

See https://wiki.strongswan.org/projects/strongswan/wiki/IKEv2CipherSuites

Currently the OpenSSL plugin is only enabled if `enableTNC` is `true`, but that option pulls in a bunch of other stuff, as well.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30494
base-commit: ce4fcfb1c546f9b27c86db2ccb3ca98cbc94efb7
