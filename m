From: "Julien Moutinho" <julm@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pagedjs-microservice: init at 1.6.10
Date: Thu, 31 Dec 2026 06:02:02 +0000
Message-ID: <609713.patch.a93ed4ca972e@nixpkgs.nixlore.dev>
In-Reply-To: <609713@nixpkgs.nixlore.dev>
References: <609713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609713/commits/a93ed4ca972e345090a3541349861af222c5a6a9
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Paged.js renders HTML into a paginated PDF; Wax calls this service for its
previews and for its PDF exports.

Upstream pins yarn 4.13 with a v8 lockfile while nixpkgs packages 4.18, which
reads v10, so the lockfile is migrated once and vendored next to the
expression. sharp builds against the system libvips, ghostscript4js against
the system ghostscript, and pagedjs-cli is pointed at nixpkgs' Chromium
instead of the browser Puppeteer would download.

Assisted-by: Hermes Agent (deepseek-v4.1-flash)
---
 .../pa/pagedjs-microservice/package.nix       |   177 +
 .../pagedjs-microservice.yarn.lock            | 14501 ++++++++++++++++
 2 files changed, 14678 insertions(+)
 create mode 100644 pkgs/by-name/pa/pagedjs-microservice/package.nix
 create mode 100644 pkgs/by-name/pa/pagedjs-microservice/pagedjs-microservice.yarn.lock

[nixlore: this patch is 550012 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/pa/pagedjs-microservice/package.nix b/pkgs/by-name/pa/pagedjs-microservice/package.nix
diff --git a/pkgs/by-name/pa/pagedjs-microservice/pagedjs-microservice.yarn.lock b/pkgs/by-name/pa/pagedjs-microservice/pagedjs-microservice.yarn.lock

The whole patch: https://github.com/NixOS/nixpkgs/commit/a93ed4ca972e345090a3541349861af222c5a6a9.patch
