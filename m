From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] apache-httpd: adopt mozilla's SSL configuration recommendation
Date: Sun, 04 Oct 2015 21:29:25 +0000
Message-ID: <10231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10231
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple of tweaks on the SSL cipher list. The list is coming from
https://mozilla.github.io/server-side-tls/ssl-config-generator

Without the change, servers configured with Nix are capped at Grade B on https://www.ssllabs.com/ssltest/index.html

Disabled RC4 which is now considered broken.
https://community.qualys.com/blogs/securitylabs/2013/03/19/rc4-in-tls-is-broken-now-what

Enabled Forward Secrecy for modern browsers.
https://en.wikipedia.org/wiki/Forward_secrecy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10231
base-commit: 3c45ef3627b710fa8c7b06717212ee3e8b32df6e
