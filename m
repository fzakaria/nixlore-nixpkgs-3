From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ACME stopped working in 16.09
Date: Wed, 14 Dec 2016 12:49:44 +0000
Message-ID: <21144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21144
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If I set up an nginx vhost that uses ACME for certificates, the acme client crashes.

### Steps to reproduce

In `configuration.nix` import:
```nix
{ config, pkgs, ...}:
{
  services.openssh = {
    enable = true;
    passwordAuthentication = false;
  };

  services.nginx = {
    enable = true;
    recommendedGzipSettings = true;
    recommendedOptimisation = true;
    recommendedProxySettings = true;
    recommendedTlsSettings = true;
    virtualHosts = {
      "arianvp.me" = {
        enableACME = true;
        forceSSL = true;
        locations."/" = {
          root = "/var/www/arianvp.me";
          index = "index.html";
        };
      };
    };
  };
}

```
Now:

```bash
# nixos-rebuild switch
● acme-arianvp.me.service - Renew ACME Certificate for arianvp.me
   Loaded: loaded (/nix/store/j3z4asccx41hz4hlrp65qwbpfjp82882-unit-acme-arianvp.me.service/acme-arianvp.me.service; bad; vendor preset: enabled)
   Active: failed (Result: exit-code) since Wed 2016-12-14 12:46:38 UTC; 30ms ago
  Process: 17881 ExecStart=/nix/store/7idrrg571y9c8bj84b36wnp0axqd5ppk-unit-script/bin/acme-arianvp.me-start (code=exited, status=2)
  Process: 17872 ExecStartPre=/nix/store/bxmkggxfi0iqs3jk3fzj804r06i9ivp6-unit-script/bin/acme-arianvp.me-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 17881 (code=exited, status=2)

Dec 14 12:46:38 nixos acme-arianvp.me-start[17881]:     self.net.get(directory).json())
Dec 14 12:46:38 nixos acme-arianvp.me-start[17881]:   File "/nix/store/fwr3rv5z3s5x6pgwrcna7jf6cpc8pd82-python2.7-acme-0.5.0/lib/python2.7/site-packages/acme/messages.py", line 169, in from_json
Dec 14 12:46:38 nixos acme-arianvp.me-start[17881]:     raise jose.DeserializationError(str(error))
Dec 14 12:46:38 nixos acme-arianvp.me-start[17881]: DeserializationError: Deserialization error: Wrong directory fields
Dec 14 12:46:38 nixos acme-arianvp.me-start[17881]: Unhandled error has happened, traceback is above
Dec 14 12:46:38 nixos acme-arianvp.me-start[17881]: Debugging tips: -v improves output verbosity. Help is available under --help.
Dec 14 12:46:38 nixos systemd[1]: acme-arianvp.me.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Dec 14 12:46:38 nixos systemd[1]: Failed to start Renew ACME Certificate for arianvp.me.
Dec 14 12:46:38 nixos systemd[1]: acme-arianvp.me.service: Unit entered failed state.
Dec 14 12:46:38 nixos systemd[1]: acme-arianvp.me.service: Failed with result 'exit-code'.
warning: error(s) occurred while switching to the new configuration

```

## Technical details

* System: 16.09.1229.f52eaf4 (Flounder)

* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: 16.09.1229.f52eaf4

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21144
