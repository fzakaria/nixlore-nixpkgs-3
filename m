From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust{Beta,Unstable} is outdated
Date: Tue, 22 Nov 2016 19:05:44 +0000
Message-ID: <17097.c262334088@nixpkgs.nixlore.dev>
In-Reply-To: <17097@nixpkgs.nixlore.dev>
References: <17097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17097#issuecomment-262334088
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just tried f731ca3 and rustUnstable isn't building:

```
source root is rust-822166b
patching sources
applying patch /nix/store/7m1x11i60p4xkb0wkmv591vajahdbvfi-disable-lockfile-check.patch
patching file src/tools/tidy/src/main.rs
applying patch /nix/store/21pn42r95749rgmrzkkmfmhmnspjnw8y-grsec.patch
patching file src/test/run-make/relocation-model/Makefile
Hunk #1 succeeded at 2 with fuzz 1.
Hunk #2 succeeded at 17 with fuzz 2 (offset -1 lines).
removed 'src/test/run-make/linker-output-non-utf8/Makefile'
removed 'src/test/run-make/linker-output-non-utf8/library.rs'
removed 'src/test/run-make/linker-output-non-utf8/exec.rs'
removed directory 'src/test/run-make/linker-output-non-utf8/'
rm: cannot remove 'src/test/run-pass/issue-36023.rs': No such file or directory
builder for ‘/nix/store/pqdfk5xpja6yhldwybqsv938fhkdy3h7-rustc-beta-2016-08-17-g822166b.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/9rdis426q568gg5backzydv76vgpal4p-cargo-master-2016-07-25.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/9rdis426q568gg5backzydv76vgpal4p-cargo-master-2016-07-25.drv’ failed
```
