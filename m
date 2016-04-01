From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] [WIP] Force no undefined symbols in shared libraries by default
Date: Fri, 01 Apr 2016 22:06:05 +0000
Message-ID: <14379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14379
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a [discussion](https://github.com/NixOS/nixpkgs/commit/5471eed63ce770491a93f5c07543ba4ba818a90e) I've tried to add a pass to cc-wrapper to make `ld` fail if there are any undefined symbols in created shared libraries by default. This should have been able to catch problems like fixed in https://github.com/NixOS/nixpkgs/commit/5471eed63ce770491a93f5c07543ba4ba818a90e -- but surprisingly, it didn't. There were no errors on building wxGTK with the fix reverted and `ldd` still shows that several libraries are not linked properly in the output. Of course, `pgadmin` fails to build. I don't have ideas what the problem is at this point ;_;

cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14379
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
