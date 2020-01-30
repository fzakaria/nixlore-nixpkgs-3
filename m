From: "Justin Humm" <justin.humm@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/29] mastodon: 3.2.2 -> 3.3.0
Date: Thu, 30 Jan 2020 05:17:48 +0000
Message-ID: <78810.patch.fe73376fcfe2@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810/commits/fe73376fcfe2eb1f72ab4ea52ad3bb0a12adc8d3
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally to running

  ./update.sh --ver v3.3.0 --patches ./resolutions.patch

I did

- Resolve merge conflicts in resolutions.patch
- Specified buildInputs for the ruby gem openssl
- Use ruby_2_7, as it is recommended in the release notes [0]
- build mastodon-assets with RAILS_ENV, as it seems to be required. It
  would probably be nice to set it to production someday, but atm it is
  set to development, as production requires OTP_SECRET to be set.

[0] https://github.com/tootsuite/mastodon/releases/tag/v3.3.0
---
 .../ruby-modules/gem-config/default.nix       |    4 +
 pkgs/servers/mastodon/default.nix             |    7 +-
 pkgs/servers/mastodon/gemset.nix              |  555 +--
 pkgs/servers/mastodon/package.json            |   92 +-
 pkgs/servers/mastodon/resolutions.patch       |   30 +-
 pkgs/servers/mastodon/source.nix              |    4 +-
 pkgs/servers/mastodon/version.nix             |    2 +-
 pkgs/servers/mastodon/version.patch           |    2 +-
 pkgs/servers/mastodon/yarn.nix                | 3152 ++++++++---------
 9 files changed, 1948 insertions(+), 1900 deletions(-)

[nixlore: this patch is 289233 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
diff --git a/pkgs/servers/mastodon/gemset.nix b/pkgs/servers/mastodon/gemset.nix
diff --git a/pkgs/servers/mastodon/package.json b/pkgs/servers/mastodon/package.json
diff --git a/pkgs/servers/mastodon/resolutions.patch b/pkgs/servers/mastodon/resolutions.patch
diff --git a/pkgs/servers/mastodon/source.nix b/pkgs/servers/mastodon/source.nix
diff --git a/pkgs/servers/mastodon/version.nix b/pkgs/servers/mastodon/version.nix
diff --git a/pkgs/servers/mastodon/version.patch b/pkgs/servers/mastodon/version.patch
diff --git a/pkgs/servers/mastodon/yarn.nix b/pkgs/servers/mastodon/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/fe73376fcfe2eb1f72ab4ea52ad3bb0a12adc8d3.patch
