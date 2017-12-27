From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No HTTPS after enabling ACME for nginx virtualHosts in 17.09
Date: Wed, 27 Dec 2017 21:57:58 +0000
Message-ID: <33116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33116
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I add a virtual host with `enableACME = true;`, `nixos-rebuild switch` shows that the certificate issuing service unit fails with `Dec 27 16:54:49 crow systemd[1]: acme-joseph-long.com.service: Main process exited, code=exited, status=2/INVALIDARGUMENT`.

I thought it would be a good time to start using HTTPS when I threw out my old nginx config for a new `virtualHosts` data structure:

```
  # Enable nginx
  services.nginx = {
    enable = true;
    recommendedGzipSettings = true;
    recommendedOptimisation = true;
    recommendedProxySettings = true;
    recommendedTlsSettings = true;
    virtualHosts."joseph-long.com" = {
      serverAliases = [ "www.joseph-long.com" ];
      enableACME = true;
      forceSSL = true;
      locations."/" = {
        root = "/srv/www";
      };
    };
  };
```

However, when I `nixos-rebuild switch`:

```
building Nix...
building the system configuration...
updating GRUB 2 menu...
activating the configuration...
setting up /etc...
setting up tmpfiles
warning: the following units failed: acme-joseph-long.com.service

● acme-joseph-long.com.service - Renew ACME Certificate for joseph-long.com
   Loaded: loaded (/nix/store/vn8sg33q7v4v7i116zg3bfm49z7i1ynz-unit-acme-joseph-long.com.service/acme-joseph-long.com.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Wed 2017-12-27 16:54:49 EST; 16ms ago
  Process: 28680 ExecStopPost=/nix/store/nd1nz5gy7y6nafshgra99bpsq6zlp5gw-unit-script/bin/acme-joseph-long.com-post-stop (code=exited, status=0/SUCCESS)
  Process: 28675 ExecStart=/nix/store/xrdf1jqxv5jwfv9iyqddr6sf9lj2lm18-unit-script/bin/acme-joseph-long.com-start (code=exited, status=2)
  Process: 28667 ExecStartPre=/nix/store/zw9nl0iicip3bla5bxxj9bawcccaq3bx-unit-script/bin/acme-joseph-long.com-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 28675 (code=exited, status=2)

Dec 27 16:54:48 crow acme-joseph-long.com-start[28675]:   "contact": [],
Dec 27 16:54:48 crow acme-joseph-long.com-start[28675]:   "initialIp": "2001:19f0:300:33d0:5400:ff:fe1a:f2ba",
Dec 27 16:54:48 crow acme-joseph-long.com-start[28675]:   "createdAt": "2017-12-27T21:54:48.784811968Z",
Dec 27 16:54:48 crow acme-joseph-long.com-start[28675]:   "Status": "valid"
Dec 27 16:54:48 crow acme-joseph-long.com-start[28675]: }
Dec 27 16:54:48 crow acme-joseph-long.com-start[28675]: 2017-12-27 21:54:48,832:DEBUG:acme.client:666: Storing nonce: [...]
Dec 27 16:54:49 crow systemd[1]: acme-joseph-long.com.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Dec 27 16:54:49 crow systemd[1]: Failed to start Renew ACME Certificate for joseph-long.com.
Dec 27 16:54:49 crow systemd[1]: acme-joseph-long.com.service: Unit entered failed state.
Dec 27 16:54:49 crow systemd[1]: acme-joseph-long.com.service: Failed with result 'exit-code'.
warning: error(s) occurred while switching to the new configuration
```

### Steps to reproduce

I don't have a spare box to test on, but I believe that adding an nginx virtualHost with `enableACME = true; forceSSL = true;` and rebuilding is enough.

## Technical details

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.61, NixOS, 17.09.2033.0c5a587eeb (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.2033.0c5a587eeb"`
 - channels(josephoenix): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33116
