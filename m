From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: result symlink stops buildPythonPackage
Date: Mon, 21 Mar 2016 13:27:40 +0000
Message-ID: <14043.c199276616@nixpkgs.nixlore.dev>
In-Reply-To: <14043@nixpkgs.nixlore.dev>
References: <14043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14043#issuecomment-199276616
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @vcunat I think `touch -h` is a good solution. I have tested it and it has the following two properties:
1. symlinks into `/nix/store` are ignored and don't appear in the wheel.
2. symlinks within a project (e.g. symlinked python files) are kept. Both the link target and the symlink appear in the wheel. The symlink becomes a copy of its target.
