From: "richardipsum" <richardipsum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cliapp: 1.20140719 -> 1.20150305
Date: Fri, 30 Oct 2015 13:07:37 +0000
Message-ID: <10717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10717
X-GitHub-Login: richardipsum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates cliapp to the latest stable release,
and also switches to fetching the source from git, instead of from a tarball.

This has been tested by running nix-shell on a python derivation
that includes cliapp as a build input, running python within the shell,
importing cliapp and checking that `cliapp.__version__` has the expected value.

It has also been tested by building and running obnam (which runtime depends on cliapp)
with `nix-shell -I "nixpkgs=$HOME/repos/nixpkgs" --pure -p obnam` and then using obnam in the resulting shell to perform a backup.

Hope this helps,
Richard Ipsum

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10717
base-commit: 4a889ddad08065973a1348deb24c0f10446629ca
