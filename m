From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openssl: Fix Windows cross compilation
Date: Tue, 10 Sep 2019 03:28:31 +0000
Message-ID: <68398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68398
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replacing `buildPackages.perl` with `perl` will require `perl` to be built for the targetPackages, hence cross compile perl when cross compiling openssl. This hopelessly fails when cross compiling to windows.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68398
base-commit: 0256080d11b53acef115d7547ad3e33e7a879e10
