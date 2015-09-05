From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Pass platform specific find flags for executables (needed by darwin)
Date: Sat, 05 Sep 2015 10:17:52 +0000
Message-ID: <9666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9666
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduces findExecutablesFlags as a variable which can be used to customize
the parameters for platform. So far used for darwin because it uses a find
which does not support "-perms /0100" whereas cygwin does not support "-perms
+0100" anymore.

This is inspired by the suggestion in https://github.com/NixOS/nixpkgs/pull/9603#issuecomment-137456599
It should solve the issue https://github.com/NixOS/nixpkgs/issues/9044

Never worked with these bits of nixpkgs so far, need some hint if this goes into the right direction or is fully off ;-)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9666
base-commit: f92e9e9fbb62e5da950676460864faa93a320085
