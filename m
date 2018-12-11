From: "YuMingLiao" <YuMingLiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error: value is null while a set was expected, at pkgs/top-level/default.nix:63:5 (when nixops deploy)
Date: Tue, 11 Dec 2018 03:05:26 +0000
Message-ID: <51858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51858
X-GitHub-Login: YuMingLiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am testing first example in [nixops] (https://nixos.org/nixops/)
nixops deploy successfully when I use nixos-18.09 channel.
The error occurs when I use nixos-unstable channel.

### Steps to reproduce
# nixops create -d simple network.nix
created deployment ‘7928a9c0-fcee-11e8-ba69-080027437e26’
7928a9c0-fcee-11e8-ba69-080027437e26
# nixops deploy -d simple
error: value is null while a set was expected, at /nix/store/hkc08vfykjn8nidf7q2zm1jka1r20rli-nixpkgs-19.03pre161883.e85c1f58680/nixpkgs/pkgs/top-level/default.nix:63:5
error: evaluation of the deployment specification failed



## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.79, NixOS, 19.03pre158246.6141939d6e0 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixpkgs-19.03pre161883.e85c1f58680"`
 - channels(demo): `"nixpkgs-19.03pre155767.8070a6333f3"`
 - channels(ted): `"nixos-19.03pre151837.ca2ba44cab4"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`

And default.nix:63:5 is about a varaible 'localSystem'.

I try 'git clone nixpkgs' and 'git log --follow -p -- pkgs/top-level/default.nix', but nothing I can understand :p .

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51858
