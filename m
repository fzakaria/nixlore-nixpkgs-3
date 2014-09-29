From: "VShell" <VShell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Updated bash to patch 50.
Date: Mon, 29 Sep 2014 11:09:26 +0000
Message-ID: <4317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4317
X-GitHub-Login: VShell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fully mitigates Shellshock and related parsing vulnerabilities, due to attackers never controlling environment variable names. Patch 50 namespaces all function definitions in the environment with a prefix of BASH_FUNCS_.

This patch could be applied in place of #4316, and should break less.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4317
base-commit: b36095578cd4b12c976c95c18610ddb7d38dcf28
