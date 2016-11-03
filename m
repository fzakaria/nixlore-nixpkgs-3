From: "mbrgm" <mbrgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] smokeping service: Use setuid-wrapped fping binary
Date: Thu, 03 Nov 2016 08:43:46 +0000
Message-ID: <20121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20121
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current default probe config uses the unwrapped fping binary, which
leads to an error because fping must be executed with elevated permissions.

I fixed this by changing the path to the default binary to the
setuid-wrapped version.

cc @cransom

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20121
base-commit: 26256b7cea2957e457a3f9d897c8eb4e3e6f134f
