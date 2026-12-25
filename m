From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neutarr: init at 1.12.0
Date: Fri, 25 Dec 2026 09:56:00 +0000
Message-ID: <606896.c8062849627@nixpkgs.nixlore.dev>
In-Reply-To: <606896@nixpkgs.nixlore.dev>
References: <606896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606896#issuecomment-8062849627
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the PR with the review fixes: the package now uses `python3Packages.buildPythonApplication` with `format = "other"`, `dontCheckPythonMetadata = true` (upstream uses poetry `package-mode = false`, so there is no installable Python package/bindings to split out), proper `dependencies`/`makePythonPath`, and `meta.changelog`. Validated with `nix-build -A neutarr --no-out-link --check` (291 tests pass, 9 skipped) and `nixfmt --check`.
