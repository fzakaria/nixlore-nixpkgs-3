From: "rrnewton" <rrnewton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: command-not-found executable is not available
Date: Sat, 09 Sep 2017 07:22:04 +0000
Message-ID: <29143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29143
X-GitHub-Login: rrnewton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I see various discussion of `command-not-found` (#1751, #12044, #11996) discussing how to fix its database, etc, but I have the much more basic problem that I don't have a `command-not-found` binary on my NixOS system.

I can see [where the source is](https://github.com/NixOS/nixpkgs/blob/48a3e1a88d0ab4e154a7b0a649136605eaefd32c/nixos/modules/programs/command-not-found/command-not-found.nix), and I can see that in `modules-list.nix` it is referenced, so [this commit](https://github.com/NixOS/nixpkgs/commit/dc7e32e618bbc962ddbdd03b596966a1deac5fb4) disabling it must no longer apply.

I don't see it [listed in the configuration options](https://nixos.org/nixos/manual/options.html).  I tried adding this to my `configuration.nix` but I got an error:

```
config.programs.command-not-found.enable = true;
```

### Steps to reproduce

Fresh install of nixos and then upgrade to unstable channel, `18.03pre114421.799435b7ca (Impala)`.
Attempt to run `command-not-found`.

## Technical details

* System: 18.03pre114421.799435b7ca (Impala)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: "18.03pre114421.799435b7ca"
* Sandboxing enabled: true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29143
