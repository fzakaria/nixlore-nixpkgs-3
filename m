From: "fabiob" <fabiob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/_1password-gui: add 1Password Environments MCP server support
Date: Mon, 21 Sep 2026 04:04:16 +0000
Message-ID: <565408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565408
X-GitHub-Login: fabiob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260921040416.FggguiF0z9d880JXPKjKGj646C24ZSWopWMfFy1haf0@z>

## Description of change

The 1Password desktop app ships an MCP server binary (`share/1password/1password-mcp`) for the [1Password Environments](https://www.1password.dev/environments/mcp-server) feature. Its IPC relay verifies connecting peers via `SO_PEERCRED` and requires the peer's effective GID to be the `onepassword-mcp` group, which must be in the user range (GID >= 1000).

Upstream's install script (`after-install.sh`, shipped inside the app bundle) creates this group and installs the binary as `root:onepassword-mcp` mode 2755 (setgid). Neither happens for Nix store paths, so MCP clients fail to authenticate with:
```
ERROR [1P:mcp/op-mcp-relay/src/handler/process.rs:73] Rejecting MCP connection: Linux peer effective GID check failed
```
This change:

- preallocates `ids.gids.onepassword-mcp = 31003` (next to the existing `onepassword` / `onepassword-cli` entries, which already document the "GID must be larger than 1000" requirement),
- creates the `onepassword-mcp` group,
- exposes the bundled binary through a world-executable setgid wrapper (`/run/wrappers/bin/1password-mcp`), mirroring upstream's mode 2755 so users do not need to be group members,
- gates all of it behind `programs._1password-gui.mcpServer.enable`, on by default, so it can be turned off on systems that do not need MCP,
- needs no package change: the package's `autoPatchelfHook` already gives the bundled binary the Nix interpreter and RUNPATH, so only these two module files change.

MCP clients can then be configured with `command = [ "1password-mcp" ]` (the wrapper is on the default PATH). Both the stable and beta channels ship the binary as `share/1password/1password-mcp`, so the wrapper path is the same whichever `channel` the package is built with. The change is also covered by a NixOS release note.

**End-to-end testing:** the change was tested by configuring [OpenCode](https://opencode.ai) (itself Nix-packaged, with its `opencode.json` generated from a NixOS home-manager module) to use the 1Password MCP server through this wrapper. The MCP `authenticate` and `list_environments` tools completed successfully through the full chain (OpenCode → wrapper → relay → desktop app), where previously every connection was rejected with the GID check error above. That run happened on a machine that also had a local stopgap wrapper at the same path, so it exercised the group and relay behaviour this module depends on rather than the module's wrapper in isolation; @archfill separately tested the module-only configuration on stable and beta (GID 31003, `root:onepassword-mcp` setgid, and a regular user can start the server through the wrapper) in #537630.

The module was also evaluated with `mcpServer.enable` at its default and set to `false`: the group and wrapper are only created in the former, and the existing `1Password-BrowserSupport` wrapper is unaffected either way.

The OpenCode configuration added for testing (home-manager `programs.opencode.settings.mcp`):
```nix
"1password" = {
  type = "local";
  command = [ "/run/wrappers/bin/1password-mcp" ];
  enabled = true;
};
```
The same packaging gap was reported for Arch-based distributions in [omacom/omarchy#11830](https://github.com/omacom/omarchy/issues/11830). The GID >= 1000 requirement was verified by disassembling the relay's `verify_connecting_process` (`op_sys_info::process_information::linux`), which rejects peers whose effective GID is `< 1000` or `65534` (nogroup).

*Note: this PR was prepared with AI assistance (analysis, patch drafting and testing were done locally by the author; the AI helped with disassembly work and drafting), per the automation/AI policy.*

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/565408
base-commit: f4bf10b8e0debbecc3e7035775945453124e9f70
