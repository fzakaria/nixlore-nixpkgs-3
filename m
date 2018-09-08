From: "vincentbernat" <vincentbernat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nginx: populate extraDomains with vhosts using useACMEHost
Date: Sat, 08 Sep 2018 16:47:04 +0000
Message-ID: <46379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46379
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

To reduce the number of issued certificates for LE, a solution is to
request one certificate for several domains. This can be done if all
domains are part of the same virual host definition (with
serverAliases) or by using useACMEHost instead of enableACME
attribute. In the later case, the user still had to add the
appropriate domains to the extraDomains attribute of the certificate.
We do that for them.

This has been tested with the following configuration:

    security.acme.production = false;
    services.nginx = {
     enable = true;
     recommendedTlsSettings   = true;

     virtualHosts."exo.89.145.160.62.nip.io" = {
       forceSSL = true;
       enableACME = true;
       serverAliases = [ "exo3.89.145.160.62.nip.io" ];
     };
     virtualHosts."exo2.89.145.160.62.nip.io" = {
       forceSSL = true;
       useACMEHost = "exo.89.145.160.62.nip.io";
       serverAliases = [ "exo4.89.145.160.62.nip.io" ];
     };
     virtualHosts."exo5.89.145.160.62.nip.io" = {
       forceSSL = true;
       enableACME = true;
     };
     virtualHosts."exo6.89.145.160.62.nip.io" = {
       forceSSL = true;
       enableACME = true;
       serverAliases = [ "exo7.89.145.160.62.nip.io" ];
     };
    };

And I get certificates with the following subject alt names:

 - DNS:exo.89.145.160.62.nip.io, DNS:exo2.89.145.160.62.nip.io,
   DNS:exo3.89.145.160.62.nip.io, DNS:exo4.89.145.160.62.nip.io
 - DNS:exo5.89.145.160.62.nip.io
 - DNS:exo6.89.145.160.62.nip.io, DNS:exo7.89.145.160.62.nip.io

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46379
base-commit: b58a230c60c31effd8eac43cb3a88d172ee19b71
