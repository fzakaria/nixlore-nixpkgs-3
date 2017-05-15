From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [bash-completion, btrfs-progs] Bash-completion doesn't work with btrfs
Date: Mon, 15 May 2017 04:18:47 +0000
Message-ID: <25793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25793
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
* `btrfs <TAB>` doesn't suggest any btrfs sub-command

### Steps to reproduce
* use following configuration in /etc/nixos/configuration.nix

    environment.systemPackages = with pkgs; [ btrfs-progs  ];
    programs.bash.enableCompletion = true;
* `nixox-rebuild switch`
* reboot the system

## Technical details

* System: NixOS: `17.09pre107265.0afb6d789c (Hummingbird)`
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: "17.09pre107265.0afb6d789c"
* Sandboxing enabled: build-use-sandbox = false

## Additional information
* bash-completion is working with git

    $ git \<TAB\>
    add    branch     clone    filter-branch    imap-send    mv     reflog     rm    submodule
    ....

I know `btrfs` have `bash-completion` support. I use it on Arch Linux before. It should already be in `btrfs-progs`.

Do I miss something?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25793
