From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: All stdenvs should have a generic libc attribute
Date: Sat, 07 Feb 2015 20:08:03 +0000
Message-ID: <6221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6221
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the linux stdenv has 

``` nix
extraAttrs = {
      inherit (stage4.pkgs) glibc;
      ...
};
```

which gives it a glibc attribute, but now that we're getting a proper darwin stdenv, it would be nice to be able to refer to its standard library generically. Darwin's stdenv already has a `libc` in its `extraAttrs`, so I think the solution to this would be as simple as putting that attribute into the linux stdenv's `extraAttrs`, or into the generic stdenv builder. Adding attributes to the various bootstrap phases will cause a massive linux rebuild though...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6221
