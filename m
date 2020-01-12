From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] Replace simp-le with lego and support DNS-01 challenge
Date: Sun, 12 Jan 2020 21:40:13 +0000
Message-ID: <77578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77578
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Continuation of #63613

Closes #34941, #35168

I have the following things still to do:

- Add a deprecation notice for `security.acme.certs.<name>.plugins` (I don't know how, need help)
- Similarly add some equivalent of `mkChangedOptionModule` to convert `extraDomains` to a list since custom webroots are no longer possible.

It is mostly backwards compatible, with a few caveats.

 - `extraDomains` can no longer have different webroots to the main webroot for the cert.
 - An email address is now mandatory for CA registration. I added a more globally scoped `security.acme.email` to make transitioning easier, and an assertion.
- Accepting terms of service was a topic discussed in the other PR. For now, I have added
`security.acme.acceptTerms` and defaulted it to `true` to avoid breaking user's configs. There may be reason to change this default depending on what reviewers think.

The following other changes were required:
 - Deprecate `security.acme.certs.<name>.plugins`, as this was specific to simp-le
 - Rename `security.acme.validMin` to `validMinDays`, to avoid confusion and errors. Lego requires the TTL to be specified in days. I have added a `mkChangedOptionModule` to cover this.
 - Add options to cover DNS-01 challenge (`dnsProvider`, `credentialsFile`, `dnsPropagationCheck`)
 - A shared state directory is now used (`/var/lib/acme/.lego`) to avoid account creation rate limits and share credentials between certs

I have tested converting my own simp-le generated certs to lego and it worked fine. I also have lego in production generating 28 HTTP validated certs and a DNS-01 cert with a bind DNS server (also on a NixOS box :smile: ). This is a non-breaking change if you haven't used custom webroots or plugins.

Also I have tried to keep the diff as small as possible but that other PR was so old it took me a full day to manually rebase on top of all the more recent changes to the ACME module. I'd be tempted to do some other cleanup to the module but there's good git blame as it is now.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77578
base-commit: a8f3903ba5ac2899d059b7586f1f047df23b25b5
