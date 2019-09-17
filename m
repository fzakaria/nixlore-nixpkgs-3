From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.splitString throws "stack overflow (possible infinite recursion)" on big strings
Date: Tue, 17 Sep 2019 08:10:32 +0000
Message-ID: <68951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68951
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
calling lib.strings.splitString on the linux kernel config throws error: stack overflow (possible infinite recursion).


**To Reproduce**

in nix repl from 
```
nix-repl> a = builtins.readFile linux.configfile

nix-repl> lib.splitString "\n" a                 
error: stack overflow (possible infinite recursion)
```

**Additional context**
I am working on improving the linux kernel integration into nixos. I have sexy features ready except for that crash.
**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.71, NixOS, 19.09.git.3f633fa (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(teto): `""`
 - channels(root): `""`
 - nixpkgs: `/home/teto/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68951
