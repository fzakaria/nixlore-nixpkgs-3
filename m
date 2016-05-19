From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make fetchFromGitHub support submodules
Date: Thu, 19 May 2016 14:04:21 +0000
Message-ID: <15559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15559
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently if your source bundle uses git submodules, you either need to use `fetchgit` or manually string together `fetchFromGitHub` invocations to plug them into the relevant locations.

The former already works, but is less efficient than it needs to be. The latter could be done by calling `fetchFromGitHub` recursively, parsing the .gitmodules file, and pulling out submodules as needed. The submodules could themselves be fetched with the equivalent of `fetchgit` (with non-GH submodules, assuming its builder script is reusable) or `fetchFromGitHub` (if the submodules come from GH)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15559
