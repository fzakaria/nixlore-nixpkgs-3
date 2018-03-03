From: "bryaan" <bryaan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Specify Version of Package in Build Inputs
Date: Sat, 03 Mar 2018 21:41:58 +0000
Message-ID: <36266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36266
X-GitHub-Login: bryaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a project where I've specified a default.nix.  I want to install a specific version of sqlite (and other packages) but cannot get it to work in the following manner.  What is the correct way of specifying package version?
```
{ pkgs ? import <nixpkgs> {} }:

with pkgs;

stdenv.mkDerivation {
  name = "mylib";
  buildInputs = [
    sqlite_3_21_0
  ];
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36266
