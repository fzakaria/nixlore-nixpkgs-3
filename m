From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vmTools.runInLinuxImage doesn't work with keepBuildTree and directory src
Date: Mon, 26 Nov 2018 12:27:55 +0000
Message-ID: <51062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51062
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A derivation that looks like this:
```
vmTools.runInLinuxImage
  ( stdenv.mkDerivation
      { src = builtins.fetchgit { ... };
        nativeBuildInputs = [ keepBuildTree ];
        ...
      }
  )
```
will fail to unpack the source with errors like:
```
cp: cannot create regular file 'myproj-8d186c1/somefile': Permission denied
```
Inspecting the stdenv script shows that the command in question looks like this:
```
cp -pr --reflink=auto -- /nix/store/vikd42y394jiw9jw7p7dpg29lpl96spk-myproj-8d186c1 myproj-8d186c1
```

I'm not sure what the right solution is for this. Closest thing to a workaround is to not use `keepBuildTree` with `runInLinuxImage` ):

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51062
