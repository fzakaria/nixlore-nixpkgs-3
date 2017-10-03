From: "hauntedhost" <hauntedhost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: beam.packages.erlangR20.elixir warning: latin1 encoding vs. utf8
Date: Tue, 03 Oct 2017 05:15:20 +0000
Message-ID: <30047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30047
X-GitHub-Login: hauntedhost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When installing latest Elixir with Erlang 20 via `beam.packages.erlangR20.elixir`, several of these warnings are emitted through the build process:

> warning: the VM is running with native name encoding of latin1 which may cause Elixir to malfunction as it expects utf8. Please ensure your locale is set to UTF-8 (which can be verified by running "locale" in your shell)

### Steps to reproduce

I'm installing through `environment.systemPackages` with [this `configuration.nix`](https://github.com/somlor/nixos-vultr-bootstrap/blob/ee219b114561d4a9d5efe6a2ecec291164db6fd5/configuration.nix) (on Vultr FWIW). Though I believe `nix-env -i beam.packages.erlangR20.elixir` on a new system may be enough to reproduce.

The only way I've gotten the warnings to subside if by specifying [this `pkgs.lib.overrideDerivation`](https://github.com/somlor/nixos-vultr-bootstrap/blob/eafa854a72ab13e2f0369f15448d8d0a3b156da1/configuration.nix#L23).

## Technical details

* System: `minimal-18.03pre116572.9824ca6975-x86_64-linux`
* Nix version: `1.11.15`
* Nixpkgs version: `18.03pre116572.9824ca6975`
* Sandboxing enabled: `false`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30047
