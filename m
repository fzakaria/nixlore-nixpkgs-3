From: "MasseGuillaume" <MasseGuillaume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: octave cannot read image (imread)
Date: Wed, 30 Jan 2019 11:48:39 +0000
Message-ID: <54929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54929
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I call the `imread` function:

```matlab
imread('image.png')
```

I get the following error

```
error: imfinfo: support for Image IO was unavailable or disabled when Octave was built
error: called from
    __imread__ at line 80 column 10
    imageIO at line 118 column 26
    imread at line 106 column 30
```

`octave` and `octaveFull` both produce the same error.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

``` 
- system: `"x86_64-linux"`
 - host os: `Linux 4.19.12, NixOS, 19.03pre164581.ae002fe44e9 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(gui): `"nixpkgs-18.03pre118061.69607d7662"`
 - channels(root): `"nixos-19.03pre164581.ae002fe44e9"`
 - nixpkgs: `/home/gui/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54929
