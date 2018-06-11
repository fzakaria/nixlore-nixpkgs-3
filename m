From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchurl: quoted arguments in curlOpts don't work
Date: Mon, 11 Jun 2018 02:43:13 +0000
Message-ID: <41820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41820
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I was trying to download something that required that I put a token to the header.
That has to be quoted mind you.

```
url = https://some.where.in.the.internet.com
curlOpts = '' -H "PRIVATE-TOKEN: XXXXXXX" ''
```
Then I got these errors:
```
curl: (6) Could not resolve host: XXXXXXXXX"
curl: (22) The requested URL returned error: 404 Not Found
```
Then it tries to download what's in the url, but It can't because that token authorizes it.

Clearly not what I wanted :)

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.43, NixOS, 18.09pre140958.696c6bed4e8 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos-18.09pre140958.696c6bed4e8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

cc @copumpkin @dtzWill

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41820
