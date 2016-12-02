From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dnsmasq fails to restart during nixos-rebuild switch
Date: Fri, 02 Dec 2016 18:27:34 +0000
Message-ID: <20863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20863
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When `nixos-rebuild switch` causes the network interfaces to be reconfigured it makes dnsmasq fail to restart. From the nixos-rebuild output:

```
...
warning: the following units failed: dnsmasq.service

● dnsmasq.service - Dnsmasq Daemon
   Loaded: loaded (/nix/store/26a85qwadw7hn4nk76n1a6rbhln4rdqx-unit-dnsmasq.service/dnsmasq.service; bad; vendor preset: enabled)
   Active: failed (Result: exit-code) since Fri 2016-12-02 18:56:03 CET; 2s ago
  Process: 25930 ExecStart=/nix/store/bgw0qjbj7p641lvq9gzlzgvg4w9aqj6m-dnsmasq-2.76/bin/dnsmasq -k --enable-dbus --user=dnsmasq -C /nix/store/12xj3ldj64jgcvsyl4ai0j22bchiar1g-dnsmasq.conf (code=exited, status=2)
  Process: 25822 ExecStartPre=/nix/store/2w3y5x590hj1ngf92phjl467fkbn4fj0-unit-script/bin/dnsmasq-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 25930 (code=exited, status=2)

Dec 02 18:56:03 lambda systemd[1]: Starting Dnsmasq Daemon...
Dec 02 18:56:03 lambda dnsmasq-pre-start[25822]: dnsmasq: syntax check OK.
Dec 02 18:56:03 lambda dnsmasq[25930]: dnsmasq: unknown interface wlp1s0
Dec 02 18:56:03 lambda systemd[1]: dnsmasq.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Dec 02 18:56:03 lambda systemd[1]: Failed to start Dnsmasq Daemon.
Dec 02 18:56:03 lambda systemd[1]: dnsmasq.service: Unit entered failed state.
Dec 02 18:56:03 lambda systemd[1]: dnsmasq.service: Failed with result 'exit-code'.
warning: error(s) occurred while switching to the new configuration
```

Some journal entries from around the time:
```
[rycee@lambda:~]$ journalctl -S 18:55:26 -u systemd -u dnsmasq -u 'network-*'
-- Logs begin at Sat 2016-08-13 00:11:44 CEST, end at Fri 2016-12-02 19:15:03 CET. --
Dec 02 18:55:26 lambda systemd[1]: Stopping Dnsmasq Daemon...
Dec 02 18:55:26 lambda dnsmasq[22608]: exiting on receipt of SIGTERM
Dec 02 18:55:26 lambda systemd[1]: Stopped Dnsmasq Daemon.
Dec 02 18:55:26 lambda systemd[1]: Stopping Address configuration of enp3s0...
Dec 02 18:55:26 lambda systemd[1]: Stopping Address configuration of wlp1s0...
Dec 02 18:55:26 lambda systemd[1]: Stopped target All Network Interfaces.
Dec 02 18:55:26 lambda systemd[1]: Stopped Link configuration of enp3s0.
Dec 02 18:55:26 lambda systemd[1]: Stopped Link configuration of wlp1s0.
Dec 02 18:55:26 lambda systemd[1]: Stopped Extra networking commands..
Dec 02 18:55:26 lambda systemd[1]: Stopped Networking Setup.
Dec 02 18:55:26 lambda network-addresses-wlp1s0-pre-stop[25288]: deleting 10.1.20.1/24...
Dec 02 18:55:26 lambda systemd[1]: Stopped Address configuration of wlp1s0.
Dec 02 18:55:26 lambda network-addresses-enp3s0-pre-stop[25284]: deleting 10.1.10.1/24...
Dec 02 18:55:26 lambda systemd[1]: Stopped Address configuration of enp3s0.
Dec 02 18:56:03 lambda systemd[1]: Starting Dnsmasq Daemon...
Dec 02 18:56:03 lambda systemd[1]: Starting Address configuration of enp3s0...
Dec 02 18:56:03 lambda systemd[1]: Starting Address configuration of wlp1s0...
Dec 02 18:56:03 lambda systemd[1]: Starting Link configuration of enp3s0...
Dec 02 18:56:03 lambda systemd[1]: Starting Link configuration of wlp1s0...
Dec 02 18:56:03 lambda network-addresses-enp3s0-start[25870]: bringing up interface...
Dec 02 18:56:03 lambda network-addresses-wlp1s0-start[25878]: bringing up interface...
Dec 02 18:56:03 lambda network-link-wlp1s0-start[25883]: Configuring link...
Dec 02 18:56:03 lambda network-link-enp3s0-start[25882]: Configuring link...
Dec 02 18:56:03 lambda systemd[1]: Started Link configuration of enp3s0.
Dec 02 18:56:03 lambda systemd[1]: Started Link configuration of wlp1s0.
Dec 02 18:56:03 lambda dnsmasq-pre-start[25822]: dnsmasq: syntax check OK.
Dec 02 18:56:03 lambda network-addresses-enp3s0-start[25870]: checking ip 10.1.10.1/24...
Dec 02 18:56:03 lambda network-addresses-wlp1s0-start[25878]: checking ip 10.1.20.1/24...
Dec 02 18:56:03 lambda network-addresses-enp3s0-start[25870]: added ip 10.1.10.1/24...
Dec 02 18:56:03 lambda dnsmasq[25930]: dnsmasq: unknown interface wlp1s0
Dec 02 18:56:03 lambda systemd[1]: dnsmasq.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Dec 02 18:56:03 lambda systemd[1]: Failed to start Dnsmasq Daemon.
Dec 02 18:56:03 lambda systemd[1]: dnsmasq.service: Unit entered failed state.
Dec 02 18:56:03 lambda systemd[1]: dnsmasq.service: Failed with result 'exit-code'.
Dec 02 18:56:03 lambda network-addresses-wlp1s0-start[25878]: added ip 10.1.20.1/24...
Dec 02 18:56:03 lambda systemd[1]: Started Address configuration of enp3s0.
Dec 02 18:56:03 lambda systemd[1]: Started Address configuration of wlp1s0.
Dec 02 18:56:03 lambda systemd[1]: Reached target All Network Interfaces.
Dec 02 18:56:03 lambda systemd[1]: Starting Networking Setup...
Dec 02 18:56:03 lambda systemd[1]: Started Networking Setup.
Dec 02 18:56:03 lambda systemd[1]: Starting Extra networking commands....
Dec 02 18:56:03 lambda systemd[1]: Started Extra networking commands..
```

My dnsmasq configuration is
```
  services.dnsmasq = {
    enable = true;
    extraConfig = ''
      interface=enp3s0
      interface=wlp1s0

      bind-interfaces

      dhcp-range=enp3s0,10.1.10.10,10.1.10.250,24h
      dhcp-range=wlp1s0,10.1.20.10,10.1.20.250,24h

      dhcp-host=00:09:6b:60:94:b5,10.1.10.100
    '';
  };
```
I think the issue stems from my use of `bind-interfaces` and the from the apparent fact that wlp1s0 is given its IP address after dnsmasq is started. From the dnsmasq FAQ:

> In "bind-interfaces" mode, dnsmasq runs through all the network interfaces available when it starts, finds the set of IP addresses on those interfaces, filters that set using the access control configuration, and then binds the set of IP addresses. Only packets sent to the allowed addresses are delivered by the kernel to dnsmasq.

So presumably it fails hard when no IP addresses are assigned to an interface.

I think a solution (beside me not using bind-interfaces) is to get dnsmasq to start slightly later, when all IP addresses have been assigned.

### Steps to reproduce

I imagine this would be experienced by anybody having dnsmasq configured using `bind-interfaces`.

## Technical details

* System: 16.09.1186.046229b (Flounder)
* Nix version: nix-env (Nix) 1.11.4

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20863
