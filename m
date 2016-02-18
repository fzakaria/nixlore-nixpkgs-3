From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chromium/plugins: use jq for extracting the Flash version
Date: Thu, 18 Feb 2016 10:57:45 +0000
Message-ID: <13094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13094
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing this with a sed expression is significantly more fragile, fragile enough that this actually ended up setting the Flash version to a Nix store path, instead of the actual version.
This breaks a bunch of websites that detect the Flash version through `navigator.plugins`, including Dropbox.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13094
base-commit: b457b7a7eacb8b7993f3753f73d11923e8650961
