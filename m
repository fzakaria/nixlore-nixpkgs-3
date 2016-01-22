From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] types: added someOf
Date: Fri, 22 Jan 2016 09:03:37 +0000
Message-ID: <12534.c173854102@nixpkgs.nixlore.dev>
In-Reply-To: <12534@nixpkgs.nixlore.dev>
References: <12534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12534#issuecomment-173854102
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig Thanks, I didn't knew the  `listOf (enum ["foo" "bar"])` way to do that.
The functionality is similar, but `listOf(enum X)` give a less understandable error message.

`type    = types.listOf (types.enum (with pkgs.fcitx-engines; [ mozc hangul ]));`  error:
```
building Nix...
building the system configuration...
error: The option value `i18n.inputMethod.fcitx.engines.[definition 1-entry 1]' in `/etc/nixos/software.nix' is not a one of <set>, <set>.
(use ‘--show-trace’ to show detailed location information)
```
`type    = types.someOf types.package  (with pkgs.fcitx-engines; [ mozc hangul ]);`  error:
```
building Nix...
building the system configuration...
trace: Invalid value(s) [/nix/store/npx2a5c2iqyffypq4k97dyqw7gbnjgs5-firefox-43.0.4].
Should be some of [/nix/store/1kvv18insxwhbfkasdywj42hl9km6pc0-fcitx-mozc-2.17.2313.102 /nix/store/a643p1qixdf96n7s2872n381j8x31jqr-fcitx-hangul-0.3.0].

error: The option value `i18n.inputMethod.fcitx.engines' in `/etc/nixos/software.nix' is not a list of derivations.
```
I can live without the error message (as it is not perfect in case of packages), so if this PR  is considered as redundant, I see no problems to have it closed.
