From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make netrc actually useful
Date: Mon, 28 Jun 2021 14:33:22 +0000
Message-ID: <41000.c869737604@nixpkgs.nixlore.dev>
In-Reply-To: <41000@nixpkgs.nixlore.dev>
References: <41000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41000#issuecomment-869737604
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to be sure this is clear: The `netrc` _only_ works when you're using `fetchurlBoot`! `fetchurlBoot` uses `builtins.fetchurl`, which makes Nix itself do the fetching. Nix itself is the one that handles the `netrc-file` option. `fetchurl` is ran inside a sandbox, so it by-default doesn't have access. Most functionality uses `fetchurl` behind the covers, but that won't work with `netrc`.

Use the following (note the `stdenv` instead of `lib` or `pkgs`):
```
with import <nixpkgs> { };
stdenv.fetchurlBoot {
  url = "https://github.com/mycompany/private-repo/archive/refs/heads/master.zip";
  sha256 = lib.fakeSha256;
}
```
Do not use:
```
with import <nixpkgs> { };
fetchurl {
  url = "https://github.com/mycompany/private-repo/archive/refs/heads/master.zip";
  sha256 = lib.fakeSha256;
}
```
Do not use:
```
with import <nixpkgs> { };
pkgs.fetchzip {
  url = "https://github.com/mycompany/private-repo/archive/refs/heads/master.zip";
  sha256 = lib.fakeSha256;
}
```
Do not use:
```
with import <nixpkgs> { };
pkgs.fetchFromGitHub {
  owner = "mycompany";
  repo = "private-repo";
  rev = "master";
  sha256 = lib.fakeSha256;
}
```
Note that it is often also not possible to change that packages need to use `fetchurlBoot`. For instance, `fetchFromGitHub` is 'hardcoded' to use `pkgs.fetchurl`: https://github.com/nixos/nixpkgs/blob/697b46aa96b9a85d324b4995f326664858062e57/pkgs/build-support/fetchgithub/default.nix#L16. You'd need to override `fetchurl` in `pkgs` before you can use `fetchurlBoot` inside `fetchFromGitHub`.
