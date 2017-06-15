From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitlab runs with errors, not web accessible
Date: Thu, 15 Jun 2017 20:40:53 +0000
Message-ID: <26610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26610
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

GitLab doesn't appear to be working, maybe due to some ruby dependencies?

Journal output: https://gist.github.com/07532b02f21720a81b8d902662538a9c

### Steps to reproduce

Snippet from `configuration.nix`:
```
  services = {
    …
    gitlab = {
      enable = true;
      port = 8081;
      databasePassword = "letmein";
      secrets = rec {
        db = "I$2z3\dbz}X`^$3xV:j5(0!EJ`3jL>";
        secret = "${db}";
        otp = "i?yV\!-A[.\.:&U$7VAo>=[yi(\"::_";
      };
    };
  };
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
```
~> nixos-version
17.03.1316.412b0a17aa (Gorilla)
~> nix-env --version
nix-env (Nix) 1.11.10
~> nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.03.1316.412b0a17aa"
~> grep build-use-sandbox /etc/nix/nix.conf
build-use-sandbox = false
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26610
