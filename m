From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torch-mlir: 0-unstable-2026-12-28 -> 20261101-unstable-2026-12-30
Date: Wed, 30 Dec 2026 11:34:13 +0000
Message-ID: <609366.c8219528519@nixpkgs.nixlore.dev>
In-Reply-To: <609366@nixpkgs.nixlore.dev>
References: <609366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609366#issuecomment-8219528519
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python packages are a sore spot for the merge bot...

One _could_ put a `buildPythonApplication` expression in by-name and use `toPythonModule` in `pkgs/development/python-modules/`, but I'm not too fond of that approach considering how brittle it tends to be. PRs that are `author:r-ryantm label:"12.approved-by: package-maintainer"` tend to get merged quickly. The issue linked by https://github.com/NixOS/nixpkgs/pull/609366#issuecomment-8217591237 also attracts committers, and pinging/requesting review from one like you did here is also effective. 

Talks and implementation have restarted recently to move more package scopes to by-name, let's hope we get by-name for python packages soon. :crossed_fingers:
