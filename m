From: "hectorj" <hectorj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dnsmasq service fails to start (is not allowed to own the service "uk.org.thekelleys.dnsmasq")
Date: Wed, 19 Jul 2017 18:46:29 +0000
Message-ID: <27504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27504
X-GitHub-Login: hectorj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
Jul 19 18:24:21 server systemd[1]: Starting Dnsmasq Daemon...
Jul 19 18:24:21 server dnsmasq-pre-start[7723]: dnsmasq: syntax check OK.
Jul 19 18:24:21 server dnsmasq[7733]: dnsmasq: DBus error: Connection ":1.31380" is not allowed to own the service "uk.org.thekelleys.dnsmasq" due to security policies in the configuration file
Jul 19 18:24:21 server dnsmasq[7733]: DBus error: Connection ":1.31380" is not allowed to own the service "uk.org.thekelleys.dnsmasq" due to security policies in the configuration file
Jul 19 18:24:21 server dnsmasq[7733]: FAILED to start up
Jul 19 18:24:21 server systemd[1]: dnsmasq.service: Main process exited, code=exited, status=5/NOTINSTALLED
Jul 19 18:24:21 server systemd[1]: Failed to start Dnsmasq Daemon.
Jul 19 18:24:21 server systemd[1]: dnsmasq.service: Unit entered failed state.
Jul 19 18:24:21 server systemd[1]: dnsmasq.service: Failed with result 'exit-code'.
```

### Steps to reproduce

This happens when I `nixops deploy [...]` a configuration containing (among other things) this expression : 

```nix
	services.dnsmasq = {
		enable = true;
		servers = [ "/consul/127.0.0.1#8600" ];
	};
```

## Technical details

* System: NixOs 17.09pre110905.0eb4f6fd25 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.12
* Nixpkgs version: 17.09pre110905.0eb4f6fd25
* Sandboxing enabled: build-use-sandbox = false

As suggested by https://nixos.org/nix-dev/2017-March/023224.html, rebooting the machine (using `nixops reboot [...]`) makes dnsmasq start properly. But that's a workaround, not a fix.

I'm not sure if this is related to #20863

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27504
