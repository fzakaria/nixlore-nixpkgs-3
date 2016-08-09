From: "lfam" <lfam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.nginx.config not working as described
Date: Tue, 09 Aug 2016 00:24:05 +0000
Message-ID: <17604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17604
X-GitHub-Login: lfam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The variable `services.nginx.config` is described as "Verbatim nginx.conf configuration." I have used this variable for a while without any problems.

However, something changed recently that caused there to be a second "http" block added to the generated /nix/store/...-nginx.conf, which causes the nginx service to fail in the configuration verification invoked in the nginx systemd unit's `ExecStartPre` field.
### Steps to reproduce

Use the nixos "unstable" channel corresponding to Git revision 20f009d56df9a0e5f224761ba48aa4142564753e.

Pass a valid nginx configuration file to `services.nginx.config`, enable `services.nginx`, and rebuild the system. `systemctl status nginx` should demonstrate that the service has failed like this:
```
nginx[14176]: nginx: [emerg] "http" directive is duplicate in /nix/store/...-nginx.conf:70
```
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  16.09pre87999.20f009d (Flounder)
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  "16.09pre87999.20f009d"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17604
