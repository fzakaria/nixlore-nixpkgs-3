From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] acme: Add "domain" option to separate domain from name
Date: Sat, 08 Apr 2017 16:01:01 +0000
Message-ID: <24745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24745
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

#24731.  I want to be able to have separate certificates for different services (SMTP, XMPP, IMAP, HTTP, etc.)  Aside from a general sense that this is the Right Way to do things, some of these services run as different users/groups, and it's thus difficult to generate a single certificate they can all read.

With the domain option, I can use the following (taken directly from [my config](https://github.com/edanaher/nixos-config/blob/master/services/prosody.nix#L7)) to create a separate certificate for each service:
```
    security.acme.certs."prosody-kdf.sh" ={
      domain = "kdf.sh";
      group = "prosody";
      allowKeysForGroup = true;
      webroot = config.security.acme.certs."kdf.sh".webroot;
};
```

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24745
base-commit: 17fc70a11d848d2dafab6d9ee030bffdf982afdd
