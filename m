From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.fonttools: 4.66.0 -> 4.69.1
Date: Sun, 27 Dec 2026 04:26:12 +0000
Message-ID: <607905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607905
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227042612.MB0IkiRh6TiehtRpndMHhzrFjIBNpS761tP26qYdcRM@z>

Tested builds: (fira-math does build with this commit from `master`)

- x86_64-linux  : fonttools builds, fire-math failed (python3.14-hypothesis-6.168.1, 6.178.0 available)
- aarch64-linux : fonttools builds, fire-math failed (cmake-4.5.2, latest)
- aarch64-darwin: fonttools builds, fire-math failed (python3.14-mistune-3.4.0, latest)

Originally `fira-math` from `nixos-unstable` broke with this error:
```text
┃        Output paths:                                                                                                                                                                        
┃          /nix/store/prlpz05v2c13a1ach1v1zgs7r4pj7kvn-fira-math-0.3.4-unstable-2023-10-09                                                                                                    
┃        Last 25 log lines:                                                                                                                                                                   
┃        >   File "/build/source/scripts/build.py", line 424, in <module>                                                                                                                     
┃        >     build('src/FiraMath.glyphspackage', toml_path='src/FiraMath.toml', output_dir='build/')                                                                                        
┃        >     ~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^                                                                                        
┃        >   File "/build/source/scripts/build.py", line 406, in build                                                                                                                        
┃        >     ufos = font.to_ufos()                                                                                                                                                          
┃        >   File "/build/source/scripts/build.py", line 175, in to_ufos                                                                                                                      
┃        >     instantiator = Instantiator.from_designspace(designspace)                                                                                                                      
┃        >   File "/nix/store/6hjdxvw4r6h29zqbqv0b5qnr8h098hrc-python3-3.13.18-env/lib/python3.13/site-packages/ufo2ft/instantiator.py", line 358, in from_designspace                        
┃        >     if designspace.findDefault() is None:                                                                                                                                          
┃        >        ~~~~~~~~~~~~~~~~~~~~~~~^^                                                                                                                                                   
┃        >   File "/nix/store/6hjdxvw4r6h29zqbqv0b5qnr8h098hrc-python3-3.13.18-env/lib/python3.13/site-packages/fontTools/designspaceLib/__init__.py", line 3144, in findDefault              
┃        >     defaultDesignLocation = self.newDefaultLocation()                                                                                                                              
┃        >   File "/nix/store/6hjdxvw4r6h29zqbqv0b5qnr8h098hrc-python3-3.13.18-env/lib/python3.13/site-packages/fontTools/designspaceLib/__init__.py", line 3015, in newDefaultLocation       
┃        >     loc[axisDescriptor.name] = axisDescriptor.map_forward(                                                                                                                         
┃        >                                ~~~~~~~~~~~~~~~~~~~~~~~~~~^                                                                                                                         
┃        >         axisDescriptor.default                                                                                                                                                     
┃        >         ^^^^^^^^^^^^^^^^^^^^^^                                                                                                                                                     
┃        >     )                                                                                                                                                                              
┃        >     ^                                                                                                                                                                              
┃        >   File "/nix/store/6hjdxvw4r6h29zqbqv0b5qnr8h098hrc-python3-3.13.18-env/lib/python3.13/site-packages/fontTools/designspaceLib/__init__.py", line 1062, in map_forward              
┃        >     axis_map = self.get_validated_map()                                                                                                                                            
┃        >   File "/nix/store/6hjdxvw4r6h29zqbqv0b5qnr8h098hrc-python3-3.13.18-env/lib/python3.13/site-packages/fontTools/designspaceLib/__init__.py", line 956, in get_validated_map         
┃        >     for input_value, output_value in self.map:                                                                                                                                     
┃        >                                      ^^^^^^^^                                                                                                                                      
┃        > TypeError: 'NoneType' object is not iterable                                                                                                                                       
┃        For full logs, run:                                                                                                                                                                  
┃          nix log /nix/store/f14yndr3ff54j5w0wrs5gmqyh7n2mjhl-fira-math-0.3.4-unstable-2023-10-09.drv                                                                                    
```
Bumping `fonttools` fixed it on the `master` branch.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/607905
base-commit: 72c1e12ebe07ae6ca7335483cfb863228b72af47
