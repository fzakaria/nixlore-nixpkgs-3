From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Mon, 20 Apr 2020 15:52:31 +0000
Message-ID: <76653.rc411491051@nixpkgs.nixlore.dev>
In-Reply-To: <76653.rc411421034@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.rc411421034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r411491051
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -0,0 +1,80 @@
> [...]
> +```
> +
> +If you want to use a library in your home directory (for instance if it doesn't have a nix derivation or is a development version) then an attribute set can be passed into `agda.withPackages` with the following arguments:
> +
> +```
> +agda.withPackages {
> +  pkgs = [ agda.standard-library ];
> +  homeLibraries = "path/to/my/package.agda-lib";

Unfortunately it doesn't work:
```
machine: output: Checking TestUserLibrary (/tmp/TestUserLibrary.agda).
 Checking TestModule (/tmp/mylib/src/TestModule.agda).
  Checking IO (/nix/store/r7dm2z5f4cbfpmbiiqjsi845iq91m9hx-standard-library-1.3/src/IO.agda).
   Checking Codata.Musical.Notation (/nix/store/r7dm2z5f4cbfpmbiiqjsi845iq91m9hx-standard-library-1.3/src/Codata/Musical/Notation.agda).
Failed to write interface /nix/store/r7dm2z5f4cbfpmbiiqjsi845iq91m9hx-standard-library-1.3/src/Codata/Musical/Notation.agdai.
/nix/store/r7dm2z5f4cbfpmbiiqjsi845iq91m9hx-standard-library-1.3/src/IO.agda:11,1-36
/nix/store/r7dm2z5f4cbfpmbiiqjsi845iq91m9hx-standard-library-1.3/src/Codata/Musical/Notation.agdai:
openBinaryFile: permission denied (Read-only file system)

error: command `agda -l standard-library -l mylib -i . TestUserLibrary.agda --local-interfaces` failed (exit code 1)
```
It tries to write interface files for the standard library as well now.
