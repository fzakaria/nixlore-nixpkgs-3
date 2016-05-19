From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] acme: added option `security.acme.preliminarySelfsigned`
Date: Thu, 19 May 2016 19:48:11 +0000
Message-ID: <15562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15562
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
- [ ] Documentation
- [ ] Code cleanup

---

Consider this WIP. This adds better Nginx integration for ACME. When Nginx was used with ACME, there's a chicken+egg problem: ACME needs Nginx to host files over HTTP, the Nginx configuration needs certificates to actually start. This problem (and solution) was covered in #12655. This PR makes sure Nginx always has certificates: if they are non-existant, it'll create self-signed ones. Once ACME created the proper certificates, Nginx is reloaded. This is based on the solution from @domenkozar.

Basically it adds the option `security.acme.enableNginxIntegration`. When enabled, it creates an one-shot service for each ACME cert that runs before Nginx. It creates a self-signed certificate if there is no certificate yet.

I'd like to know whether this PR is the right direction. Maybe we want a single service that creates self-signed certificates for all ACME certs, instead of separate services? Separate services have the advantage that they can be individually disabled. A single service will probably make the Nix expression less complex.

I also considered doing this in a separate module, but since I wanted `security.acme.enableNginxIntegration` I needed to add the option to acme.nix anyway. Let me know what is considered best-practice in this regard.

For apache/httpd support the same service can be reused. I haven't added this in this PR because I don't have a apache setup atm.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15562
base-commit: 71c9c5dffe365dcf2f6d0b627d182e01bb2b5f96
