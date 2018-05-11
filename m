From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: runInLinuxVM fails if preVM creates $out as a regular file
Date: Fri, 11 May 2018 21:25:04 +0000
Message-ID: <40383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40383
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

runInLinuxVM will fail if the preVM phase creates $out as a regular file (rather than a directory).

The cause of the failure is this line: https://github.com/NixOS/nixpkgs/blob/51998c675acfd6b2bb4f07bc4910bca7e8a96c9c/pkgs/build-support/vm/default.nix#L247

The solution is to modify that code to only attempt to create $out as a directory if it does not already exist (i.e., if preVM hasn't already created it).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40383
