From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rift-wm: 0.8.5 -> 0.9.4
Date: Fri, 04 Dec 2026 14:17:18 +0000
Message-ID: <595960.r6190525639@nixpkgs.nixlore.dev>
In-Reply-To: <595960@nixpkgs.nixlore.dev>
References: <595960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595960#pullrequestreview-6190525639
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204141718.FYvbC8LBi5JeAxl3Um8XB7YmGF6IZ5xjN46ZMsYL7kk@z>

Approved.

Built locally on `aarch64-darwin`. I ran:
```bash

[nix-shell:~/.cache/nixpkgs-review/pr-595960]$ .../bin/rift --version
rift 0.8.9


[nix-shell:~/.cache/nixpkgs-review/pr-595960]$ .../bin/rift-cli --help
Command-line interface for rift window manager

Usage: rift-cli <COMMAND>

Commands:
  settings   Open Rift’s native Settings window
  query      Query information from rift
  execute    Execute commands in rift
  subscribe  Event subscription commands
  service    Manage the launchd service for rift
  help       Print this message or the help of the given subcommand(s)

Options:
  -h, --help     Print help
  -V, --version  Print version


[nix-shell:~/.cache/nixpkgs-review/pr-595960]$ .../bin/rift --help
Usage: rift [OPTIONS] [COMMAND]

Commands:
  service  Manage the launchd service for rift
  help     Print this message or the help of the given subcommand(s)

Options:
      --one
          Only run the window manager on the current space

      --default-disable
          Disable new spaces by default.

          Ignored if --one is used.

      --no-animate
          Disable animations

      --validate
          Check whether the saved layout snapshot can be loaded

      --restore
          Restore the master layout file saved at shutdown

      --record <RECORD>
          Record reactor events to the specified file path. Overwrites the file if exists

      --config <PATH>
          Path to configuration file to use (overrides default)

  -h, --help
          Print help (see a summary with '-h')

  -V, --version
          Print version

[nix-shell:~/.cache/nixpkgs-review/pr-595960]$ .../bin/rift --one
NOTICE: by default rift starts in a deactivated state.
            you must activate it by using the toggle_spaces_activated command.
            by default this is bound to Alt+Z but can be changed in the config file.
*** Recognized (0x6d) family*** (24 cols X 18 rows)

```
Running `../bin/rift --one` and activating using `alt+z` tiles the windows and the menu bar icon is visible.

Reviewed-by: naderhaj <naderhaj@users.noreply.github.com>
