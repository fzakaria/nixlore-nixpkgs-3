From: "sh01" <sh01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-container.pl has overly strict sanity checks
Date: Fri, 29 Apr 2016 22:29:19 +0000
Message-ID: <15089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15089
X-GitHub-Login: sh01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

nixos-container.pl checks container names against "^[a-zA-Z0-9-]+$" before operating on them. This is overly strict, and in particular more strict than what NixOS will create via configuration.nix container specs, which support e.g. container names with underscores just fine.
This means such containers can be created without issue, and nixos-container will then refuse to operate on them.
The relevant check should be relaxed to match the limits of configuration.nix, or removed entirely.
### Steps to reproduce

Declaratively produce a container containing an underscore in its name. Attempt to manipulate it with nixos-container.
## Technical details
- System: NixOS 16.03.581.e409886 (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.03.616.4ac4b35

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15089
