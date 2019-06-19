From: "ebonetti" <ebonetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kubernetes: syntax error near unexpected token `done'
Date: Wed, 19 Jun 2019 23:29:46 +0000
Message-ID: <63544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63544
X-GitHub-Login: ebonetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Experimenting with kubernetes with master and node on localhost: kubernetes roles are well defined, still `nixos-rebuild switch --upgrade` fails:

```
warning: the following units failed: kube-control-plane-online.service

● kube-control-plane-online.service - Kubernetes control plane is online
   Loaded: loaded (/nix/store/ab32b9pq98p733chdlmgrxg6lx2mldp5-unit-kube-control-plane-online.service/kube-control-plane-online.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Thu 2019-06-20 01:04:58 CEST; 1s ago
  Process: 4147 ExecStartPre=/nix/store/wdnlnknjn74rlydq4h0268084pyvm8bz-unit-script-kube-control-plane-online-pre-start (code=exited, status=2)

Jun 20 01:04:58 nixos systemd[1]: Starting Kubernetes control plane is online...
Jun 20 01:04:58 nixos wdnlnknjn74rlydq4h0268084pyvm8bz-unit-script-kube-control-plane-online-pre-start[4147]: /nix/store/wdnlnknjn74rlydq4h0268084pyvm8bz-unit-script-kube-control-plane-online-pre-start: line 5: syntax error near unexpected token `done'
Jun 20 01:04:58 nixos systemd[1]: kube-control-plane-online.service: Control process exited, code=exited, status=2/INVALIDARGUMENT
Jun 20 01:04:58 nixos systemd[1]: kube-control-plane-online.service: Failed with result 'exit-code'.
Jun 20 01:04:58 nixos systemd[1]: Failed to start Kubernetes control plane is online.
warning: error(s) occurred while switching to the new configuration
```


### Steps to reproduce

```
  services.kubernetes = {
   roles = ["master" "node"];
   addons.dashboard.enable = true;
   masterAddress = "localhost";
  };
```

## Technical details

```
sudo nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.52, NixOS, 19.09pre183392.83ba5afcc96 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre183392.83ba5afcc96"`
 - channels(ebonetti): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Thanks for this great OS, keep up the great work :)
Enrico Bonetti Vieno

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63544
