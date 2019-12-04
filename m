From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus: bundle the webui assets and build the new React UI
Date: Wed, 04 Dec 2019 14:46:23 +0000
Message-ID: <74987.patch.a5fc982ea57b@nixpkgs.nixlore.dev>
In-Reply-To: <74987@nixpkgs.nixlore.dev>
References: <74987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74987/commits/a5fc982ea57b7c8d4bd34a27f4138841cfbf4f1e
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v2.14 introduced a new experimental React UI and changed how web assets
are bundled with Prometheus. A separate pre-build command is required to
generate an asset bundle that gets statically linked into the Prometheus
binary.
---
 .../servers/monitoring/prometheus/default.nix |    54 +-
 .../prometheus/update-webui-deps.sh           |    20 +
 .../monitoring/prometheus/webui-package.json  |    96 +
 .../monitoring/prometheus/webui-yarndeps.nix  | 11885 ++++++++++++++++
 4 files changed, 12042 insertions(+), 13 deletions(-)
 create mode 100755 pkgs/servers/monitoring/prometheus/update-webui-deps.sh
 create mode 100644 pkgs/servers/monitoring/prometheus/webui-package.json
 create mode 100644 pkgs/servers/monitoring/prometheus/webui-yarndeps.nix

[nixlore: this patch is 479008 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/monitoring/prometheus/default.nix b/pkgs/servers/monitoring/prometheus/default.nix
diff --git a/pkgs/servers/monitoring/prometheus/update-webui-deps.sh b/pkgs/servers/monitoring/prometheus/update-webui-deps.sh
diff --git a/pkgs/servers/monitoring/prometheus/webui-package.json b/pkgs/servers/monitoring/prometheus/webui-package.json
diff --git a/pkgs/servers/monitoring/prometheus/webui-yarndeps.nix b/pkgs/servers/monitoring/prometheus/webui-yarndeps.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/a5fc982ea57b7c8d4bd34a27f4138841cfbf4f1e.patch
