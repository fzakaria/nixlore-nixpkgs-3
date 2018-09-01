From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild fails to reload user service files due to bug in switch-to-configuration.pl
Date: Sat, 01 Sep 2018 07:50:22 +0000
Message-ID: <45897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45897
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Upon `nixos-rebuild switch --upgrade` I encountered an error and tracked it to the following:

In line 422 of `switch-to-configuration.pl` the line
`
system("su", "-l", $name, "-c", "XDG_RUNTIME_DIR=/run/user/$uid @systemd@/bin/systemctl --user daemon-reload");
`
tries to execute
`
XDG_RUNTIME_DIR=/run/user/1000 /nix/store/dzn7zyf1dhxlvrbpgnyn7di58zvfblrq-systemd-239/bin/systemctl --user daemon-reload
`
which apparently fails with:
`
fish: Unsupported use of '='. To run '/nix/store/dzn7zyf1dhxlvrbpgn
yn7di58zvfblrq-systemd-239/bin/systemctl' with a modified environment, please use 'env XDG_RUNTIME_DIR=/run/user/1000 /nix/store/dzn7zyf1dhxlvrbpgnyn7di58zvfblrq-systemd-239/bin/systemctl…'
`

The problem here is, that su will invoke the users default shell, which is fish in this case, while the shell command clearly was meant to be executed by a posix compliant shell.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.1, NixOS, 18.09pre150708.083220867c7 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(pantarhei): `"nixos-18.09pre139749.17b2ef2461c"`
 - channels(root): `"nixos-18.09pre150708.083220867c7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45897
