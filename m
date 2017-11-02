From: "TMVector" <TMVector@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: srcOnly does not pass through
Date: Thu, 02 Nov 2017 20:22:40 +0000
Message-ID: <31152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31152
X-GitHub-Login: TMVector
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The [`srcOnly`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/src-only/default.nix) utility function accepts additional attributes in its parameter set, but does nothing with them.

One might expect the below example to work, since the attribute `sourceRoot` is not accepted, but it does not. It fails with `unpacker produced multiple directories`.
```
pkgs.srcOnly {
  name = "tar-with-multiple-dirs";
  src = ./example.tar.gz;
  sourceRoot = ".";
}
```

-----

It seems sensible that this function should either:
- pass the attributes through to `mkDerivation`, or
- not accept them in the first place, as it is confusing.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31152
