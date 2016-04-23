From: "zohl" <zohl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postgresql service: initialScript fixup
Date: Sat, 23 Apr 2016 19:45:45 +0000
Message-ID: <14936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14936
X-GitHub-Login: zohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing the script via `cat` loses information on the script's directory. This leads to incorrect behavior of `\include_relative` command.

Note that the output of the script can slightly differ (e.g. psql will supply errors with line numbers), which may affect automated testing.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14936
base-commit: f83f6cb6c823d25f2f2ed56749002c7d11824c78
