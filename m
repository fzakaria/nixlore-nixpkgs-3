From: "atopuzov" <atopuzov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/ttyd: init
Date: Thu, 12 Sep 2019 18:03:56 +0000
Message-ID: <68604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68604
X-GitHub-Login: atopuzov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I have been using [shellinabox](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/shellinabox.nix) but the terminal implementation leaves something to be desired. And since [ttyd](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/ttyd/default.nix) is already in nixpkgs i decided to give it a go and write a module for it.
TLDR:
ttyd enables you (like shellinabox) to expose a shell over a websocket.

Tested out on nixos 19.03 by including this module and adding ttyd to pkgs in override.

Sample service configuration:
```
  services.ttyd = {
    enable = true;
    clientOptions = {
      "fontFamily" = "Fira Code";
      "fontSize" = "16";
    };
  };
```
Relevant part of the nginx configuration
```
services.nginx = {
  virtualHosts."mydomain.tld" = {
    locations = {
      "/console" = {
        proxyPass = "http://localhost:7681/";
        proxyWebsockets = true;
        extraConfig = ''
          if ($scheme = 'http') {
              rewrite ^ https://$http_host$request_uri? permanent;
          };
        '';
      };
    };
  };
};
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68604
base-commit: fcb5d7ebf8c3877a78dc9b1633bae25a9a8fb86d
