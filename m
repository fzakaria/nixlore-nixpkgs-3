From: "rhokue" <rhokue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: R: Sys.which function fails
Date: Thu, 04 Apr 2019 13:28:03 +0000
Message-ID: <58963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58963
X-GitHub-Login: rhokue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When running `Sys.which` function, an error occurs.

Apparently [`which` is a run-time dependency of R](https://github.com/HenrikBengtsson/Wishlist-for-R/issues/36). But [`which` is also defined as `buildInputs` in the nixpkgs-declaration of R](https://github.com/NixOS/nixpkgs/blob/8dcba2b842259b8b747dba6a4891b8cad3e4c03f/pkgs/applications/science/math/R/default.nix#L23). So I don't know why it doesn't work.

### Steps to reproduce

```sh
$ nix-env -iA nixpkgs.R
$ R
> Sys.which("sh")
Error in system(paste(which, shQuote(names[i])), intern = TRUE, ignore.stderr = TRUE) : 
  error in running command
```

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.5.0, macOS 10.14.4`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.1`
 - channels(username): `"nixpkgs-19.09pre170739.1a95a36dbf1"`
 - nixpkgs: `/Users/username/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58963
