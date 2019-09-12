From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fscrypt: unstable-2019-08-29 -> 0.2.5
Date: Thu, 12 Sep 2019 19:32:56 +0000
Message-ID: <68610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68610
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis you've added `deps.nix` in aeef53e5dd01bd70ff380fc522e13f9a9c68432d but AFAIK this is not required as the source-code of this projects is included in the upstream repository: https://github.com/google/fscrypt/tree/master/vendor/github.com

If I build without `deps.nix` I only get a single difference which probably depends on the Nix path:
```diff
$ diffoscope /nix/store/wy8adx1f4awxbl7kbvzgx5gin3a3ilkh-fscrypt-unstable-2019-08-29-bin /nix/store/4p5kkw9ikmg0kyrqpj15jgrjp2g7z6mb-fscrypt-unstable-2019-08-29-bin
--- /nix/store/wy8adx1f4awxbl7kbvzgx5gin3a3ilkh-fscrypt-unstable-2019-08-29-bin
+++ /nix/store/4p5kkw9ikmg0kyrqpj15jgrjp2g7z6mb-fscrypt-unstable-2019-08-29-bin
├── bin
│ ├── fscrypt
│ │ ├── readelf --wide --notes {}
│ │ │ @@ -1,8 +1,8 @@
│ │ │  
│ │ │  Displaying notes found in: .note.ABI-tag
│ │ │    Owner                 Data size	Description
│ │ │    GNU                  0x00000010	NT_GNU_ABI_TAG (ABI version tag)	    OS: Linux, ABI: 2.6.32
│ │ │  
│ │ │  Displaying notes found in: .note.go.buildid
│ │ │    Owner                 Data size	Description
│ │ │ -  Go                   0x00000053	Unknown note type: (0x00000004)	   description data: 77 31 37 71 55 63 63 65 62 5f 4d 4d 47 4a 72 79 49 32 76 31 2f 39 47 47 72 44 74 63 41 53 79 47 69 45 68 59 46 6e 6b 6a 36 2f 53 32 55 4f 66 6f 6f 6c 67 56 32 79 2d 30 68 67 53 71 73 73 2f 47 6d 4f 37 65 71 57 2d 53 2d 6a 65 39 51 33 67 47 35 51 63 
│ │ │ +  Go                   0x00000053	Unknown note type: (0x00000004)	   description data: 77 31 37 71 55 63 63 65 62 5f 4d 4d 47 4a 72 79 49 32 76 31 2f 39 47 47 72 44 74 63 41 53 79 47 69 45 68 59 46 6e 6b 6a 36 2f 53 32 55 4f 66 6f 6f 6c 67 56 32 79 2d 30 68 67 53 71 73 73 2f 79 6a 71 4c 75 57 38 4a 6f 64 34 74 53 30 6c 72 79 72 73 63 
│ ├── pam_fscrypt
│ │ ├── readelf --wide --notes {}
│ │ │ @@ -1,8 +1,8 @@
│ │ │  
│ │ │  Displaying notes found in: .note.ABI-tag
│ │ │    Owner                 Data size	Description
│ │ │    GNU                  0x00000010	NT_GNU_ABI_TAG (ABI version tag)	    OS: Linux, ABI: 2.6.32
│ │ │  
│ │ │  Displaying notes found in: .note.go.buildid
│ │ │    Owner                 Data size	Description
│ │ │ -  Go                   0x00000053	Unknown note type: (0x00000004)	   description data: 58 62 65 64 6c 2d 4d 37 36 4f 6c 73 31 6a 2d 62 35 6a 49 50 2f 30 32 33 6d 6d 31 37 45 64 5f 5a 6f 6b 38 52 4f 65 62 62 76 2f 75 33 72 46 5a 54 75 38 71 45 5a 30 48 58 43 48 66 43 70 66 2f 47 6b 7a 78 36 61 61 33 2d 6e 74 70 50 31 56 65 53 51 6b 56 
│ │ │ +  Go                   0x00000053	Unknown note type: (0x00000004)	   description data: 58 62 65 64 6c 2d 4d 37 36 4f 6c 73 31 6a 2d 62 35 6a 49 50 2f 30 32 33 6d 6d 31 37 45 64 5f 5a 6f 6b 38 52 4f 65 62 62 76 2f 75 33 72 46 5a 54 75 38 71 45 5a 30 48 58 43 48 66 43 70 66 2f 73 53 70 58 66 72 41 6f 30 2d 53 53 35 6a 56 74 42 49 5f 32 
```
Am I missing something or can I simply drop `deps.nix`?

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68610
base-commit: 0588d2d9de3fd8e16993ec4ebf882849db47f375
