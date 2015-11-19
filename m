From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Standardize input method management
Date: Thu, 19 Nov 2015 00:47:02 +0000
Message-ID: <11138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11138
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue's goal is in a first time to gather input methods users and maintainers feedback to standardize input method management in NixOS. 
Everybody input is welcomed.

After that, sub-issues could be generated for related tasks, and this issue could be used to track the overall process.

---

Currently, input methods are managed in different ways:
- [ibus](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/ibus.nix) is using `programs.ibus.enable` and `programs.ibus.plugins` modules.
- [uim](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/uim.nix) is using `uim.enable` module and has no particular way to manage plugins.
- [fcitx](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/inputmethods/fcitx/wrapper.nix) use a wrapper package where plugins can be specified by overriding the derivation.
- [nabi](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/inputmethods/nabi/default.nix) is a standard package.

Propositions:
#### 1. Use a consistent module namespace

input methods in:
- `programs` namespace: `uim.enable` would change to `programs.uim.enable`.
- root: `programs.ibus.enable` would change to `ibus.enable`.
- a new dedicated namespace, eg `i18n.inputMethod.ibus.enable`.

**Currently chosen implementation: new `i18n.inputMethod` namespace.**
#### 2. Provide modules for every input method

Input methods usually require a few tweaks, like gtk and qt modules to be set in the environment, to work.
As NixOS modules are a user-friendly way to manage this problem, modules should be provided for every input method if possible.
In current state that would translate in adding modules for `nabi` and `fcitx`.
#### 3. Factorize pkgs hierarchy

Currently there is one folder per input method and per engine. As we add engines, `pkgs/tools/inputmethods` will get crowded. This has no undesirable effect, but it might be a good idea to keep the directory clean and structured.

Propositions:
a. do like pidgin, have a `{input-method}-engines` folder for each input method and put each engine in a sub directory:

```
./pkgs/tools/inputmethods/fcitx-engines
├── fcitx-anthy
│   └── default.nix
├── fcitx-hangul
│   └── default.nix
├── fcitx-mozc
│   └── default.nix
└── fcitx-skk
    └── default.nix
```

b. create a sub-folder `engines` in each input method:

```
./pkgs/tools/inputmethods/fcitx/engines
├── fcitx-anthy
│   └── default.nix
├── fcitx-hangul
│   └── default.nix
├── fcitx-mozc
│   └── default.nix
└── fcitx-skk
    └── default.nix
```

c. or keep the status quo and keep adding every engine under `pkgs/tools/inputmethods`

**Currently chosen implementation: a.**

---

update: 
- added "3. Factorize pkgs hierarchy"
- updated "1. Use a consistent module namespace" dedicated namespace to `i18n.inputMethod`
- added status

---
#### Status

see work in progress PR #11254

---

cc 
@gebner ibus maintainer
@iyzsong fcitx maintainer
@wavewave nabi maintainer
@taku0 uim main commiter

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11138
