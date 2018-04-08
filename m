From: "baroncharlus" <baroncharlus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Add `stubby` DNS-over-TLS service module
Date: Sun, 08 Apr 2018 01:04:06 +0000
Message-ID: <38586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38586
X-GitHub-Login: baroncharlus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This change provides a module wrapper for the `stubby` package maintained by @leenaars. it allows the user to customize the service configuration. This was prompted by my wish to run `unbound` and `stubby` in tandem on my NixOS machine.

###### Things done

This change implements the systemd service and ability to easily declare certain common `stubby` settings from `configuration.nix`.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
---

I tested this by building and running the service successfully on my system. In particular, I tested passing in custom values the listening addresses.

Example configuration with `unbound`:
```nix
{
   services.stubby.enable = true;
   services.stubby.listenAddresses = [ "127.0.0.1@8053" "0::1@8053" ];

   services.unbound = { 
     enable = true;
     allowedAccess = [ 
       "192.168.1.1/24"
     ];  
     extraConfig = ''
       hide-identity: yes
       hide-version: yes
       qname-minimisation: yes
       harden-short-bufsize: yes
       harden-large-queries: yes
       harden-glue: yes
       harden-dnssec-stripped: yes
       harden-below-nxdomain: yes
       harden-referral-path: yes
       use-caps-for-id: yes
       do-not-query-localhost: no
     forward-zone:
       name: "."
         forward-addr: 127.0.0.1@8053
     '';
   };  
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38586
base-commit: 2e0dfb49f7a973e8701e00c88c4e97340fa6c623
