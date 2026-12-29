From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torch-mlir: init at 0-unstable-2026-12-28
Date: Tue, 29 Dec 2026 16:27:29 +0000
Message-ID: <608658.c8192211706@nixpkgs.nixlore.dev>
In-Reply-To: <608658@nixpkgs.nixlore.dev>
References: <608658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608658#issuecomment-8192211706
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229162729.a6z4bPzPs_Xqhc-07DJ8bIRQaC1Z4YrPkecCK9yL8Bw@z>

You'll find many instances of `toPythonApplication` in `pkgs/by-name/` and use of `buildPythonPackage` in `pkgs/development/python-modules/`. 

Regarding the clang stdenv: Try using the pattern `buildPythonPackage.override { stdenv = clangStdenv; } (finalAttrs: {`
