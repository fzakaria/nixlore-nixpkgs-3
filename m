From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] git: Provide GIT_SSL_CAINFO if missing
Date: Thu, 09 Oct 2014 15:11:21 +0000
Message-ID: <4440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4440
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This wraps the git components that depend on cacert, and sets `$GIT_SSL_CAINFO` to `$SSL_CERT_FILE` if it is set.

This way, git installed outside of NixOS also has access to the CA certs, and there's only one environment variable needed in NixOS.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4440
base-commit: f9fddf1e78e48f1810a1ac60431adc17ffc62700
