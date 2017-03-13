From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wordpress: security upgrade: 4.7.2 -> 4.7.3 & other improvements
Date: Mon, 13 Mar 2017 12:15:44 +0000
Message-ID: <23837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23837
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Upgrade WordPress to 4.7.3. See the [release notes](https://wordpress.org/news/2017/03/wordpress-4-7-3-security-and-maintenance-release/).

* Move the wordpress source derivation to the attribute `pkgs.wordpress`. This makes it easier to override.

* Also introduce the `package` option for the wordpress virtual host config which defaults to `pkgs.wordpress`. This enables multiple wordpress installations with different versions.

* Also fixed the test in `nixos/tests/wordpress.nix`.

Since this is a security update it should be cherry picked on `release-16.09` and `release-17.03`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23837
base-commit: 26fc26a97923d2f803233b3812296c131799b2db
