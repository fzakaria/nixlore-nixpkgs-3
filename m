From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/jenkins: rework environment handling
Date: Sun, 04 Oct 2015 15:03:36 +0000
Message-ID: <10227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10227
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jenkins gets (by default) an additional environment of

  { NIX_REMOTE = "daemon"; }

This has the following problems:
1. NIX_REMOTE disappears when users specify additional environment
    variables, because defaults have low merge priority.
2. nix cannot be used without additional NIX_PATH envvar, which is
    currently missing.
3. If you try to use HTTPS, you'll see that jenkins lacks
    SSL_CERT_FILE, causing it to fail.

This commit adds config.environment.sessionVariables and NIX_REMOTE to
the set of variables that are always there for jenkins, making nix and
HTTPS work out of the box.

services.jenkins.environment is now empty by default.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10227
base-commit: f91c5bcc7a1e171ea19c55cdf45bb3de9bcaf396
