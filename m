From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv/stripHash: print to stdout, not to variable
Date: Fri, 07 Oct 2016 11:48:28 +0000
Message-ID: <19324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19324
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stripHash` documentation states that it prints out the stripped name to
the stdout, but the function stored the value in `strippedName`
instead.

Basically all usages did something like
`$(stripHash $foo | echo $strippedName)` which is just braindamaged.
Fixed the implementation and all invocations.

cc @fpletz 
fixes #4045

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19324
base-commit: 995b64f9dd2c74789a4f0c775e3e2c139ff20623
