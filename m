From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/apache: Replace port option by listen option
Date: Sun, 25 Jan 2015 21:21:21 +0000
Message-ID: <5964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5964
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The port option only allowed a port setting, the listen option supports both:
ip and port setting. Eg listen = { ip: "*"; port = 443; }

Well - yes -this is not backward compatible. However adding a compatibility layer would mean adding a lot of code which needs to be maintained - there is not much which can go wrong because if the user changed the port nixos-rebuild will fail - and if he didn't defaultListen will behave like port did.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5964
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
