From: "Sorixelle" <Sorixelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elixir's setupHook causes compiler to emit warnings for all code
Date: Wed, 15 Apr 2020 04:53:36 +0000
Message-ID: <85265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85265
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The `setupHook` in `elixir` is causing all compilation of Elixir source files to emit warnings for files in Elixir's standard library. This only occurs when the compiler is being run inside of `nix-shell`, and does not occur when `elixir` is installed globally, eg. through `environment.systemPackages` in NixOS.

**To Reproduce**
Steps to reproduce the behavior:
1. Start a shell containing Elixir with `nix-shell -p elixir`
2. Run `mix new test` to generate a sample Elixir project
3. cd into the new `test` directory and run `mix compile` to compile the project.
4. Observe the large amount of warnings emitted, as shown [here](https://pastebin.com/w6gXj3XJ).

**Expected behavior**
The compiler should not emit the warnings it does, and simply output only the following:
```
Compiling 1 file (.ex)
Generated test app
```

**Additional context**
This issue seems to be caused by setting `ERL_LIBS` in Elixir's `setupHook`. Unsetting this environment variable while in the `nix-shell` does cause the compiler warnings to go away. I'm not sure what the purpose of setting this variable is, so I don't know if the solution is as simple as just removing the `setupHook`, or if there's a bit more nuance here.

This issue affects Elixir 1.8 - 1.10. Elixir 1.6 and 1.7 are not affected by this. Elixir 1.8 in particular emits absolute paths beginning with `/build/source`, which looks to me like a remnant of the build environment.

**Notify maintainers**
@the-kenny @Havvy @couchemar @ankhers @filalex77 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.2, NixOS, 20.09pre219796.f601ab37c2f (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"home-manager, nixos-20.09pre219796.f601ab37c2f"`
 - channels(ruby): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - elixir
  - elixir_1_10
  - elixir_1_9
  - elixir_1_8
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85265
