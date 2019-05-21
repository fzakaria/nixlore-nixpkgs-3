From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bash 5 & nix-info: unrecognized flag '-m'
Date: Tue, 21 May 2019 01:45:46 +0000
Message-ID: <61777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61777
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Not certain this is a real issue. Test-driving bash 5 (`5.0.2(1)-release`) on darwin, and got a failure trying to run the usual issue-template nix-info command for another report.

Also not quite sure if it's helpful to report these before there's any real effort to move to bash 5. Asked on #nixos but didn't get a response; feel free to set me straight :)

### Steps to reproduce

in darwin-configuration.nix:

    nixpkgs.overlays = [
        (self: super: {
          bashInteractive = super.bashInteractive_5;
        })
    ];

then 

    $ nix-shell -p nix-info --run "nix-info -m"
    error: unrecognised flag '-m'
    Try '/Users/abathur/.nix-profile/bin/nix-shell --help' for more information.

## Technical details

Info (run separately from bash 4 shell...):

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.5.0, macOS 10.14.4`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2`
 - channels(abathur): `"nixpkgs-19.09pre174594.0c0954781e2, darwin"`
 - nixpkgs: `/Users/abathur/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61777
