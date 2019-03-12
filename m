From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libosmium: 2.15.0 -> 2.15.1
Date: Tue, 12 Mar 2019 23:11:47 +0000
Message-ID: <57286.r213694502@nixpkgs.nixlore.dev>
In-Reply-To: <57286@nixpkgs.nixlore.dev>
References: <57286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57286#pullrequestreview-213694502
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tests done:
* built application osmium-tool, which depends on this library:
  ```bash
  nix-build -A osmium-tool https://github.com/r-ryantm/nixpkgs/archive/59db0ca1eadeb8dd07e327cdb2ec985ef6cc8b6d.tar.gz
   ```
* smoke-tested the resulting binary:
   * ```bash
     /nix/store/jlp28fhfwq2i2ny6173m5y06yw4q3gyc-osmium-tool-1.10.0/bin/osmium --version
     ```
     ```
     osmium version 1.10.0
     libosmium version 2.15.1
     Copyright (C) 2013-2018  Jochen Topf <jochen@topf.org>
     License: GNU GENERAL PUBLIC LICENSE Version 3 <https://gnu.org/licenses/gpl.html>.
     This is free software: you are free to change and redistribute it.
     There is NO WARRANTY, to the extent permitted by law.
     ```
   * ```bash
     /nix/store/jlp28fhfwq2i2ny6173m5y06yw4q3gyc-osmium-tool-1.10.0/bin/osmium fileinfo $SOME_PBF_FILE
     ```
     (output looked sensible)

Reviewed-by: das-g <das-g@users.noreply.github.com>
