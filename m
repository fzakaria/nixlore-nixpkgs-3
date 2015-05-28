From: "ragnard" <ragnard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] apache-kafka: Treat exit code 143 as success.
Date: Thu, 28 May 2015 09:56:56 +0000
Message-ID: <8034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8034
X-GitHub-Login: ragnard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JVMs exit with exit code 128+signal when receiving a (terminating) signal. This means graceful termination of a JVM after receiving a SIGTERM (systemd defaul) will result in 143, so add that to `SuccessExitStatus` in systemd service unit.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8034
base-commit: 026aa123a411d186614e3b7ce0092b2809394e1e
