From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openldap: add -h urlList in service so LDAP TLS could be enabled
Date: Sat, 11 Jun 2016 17:20:33 +0000
Message-ID: <16148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16148
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

snip from the slapd manpage:

```
-h URLlist
       slapd will by default serve ldap:/// (LDAP over TCP on all interfaces on default LDAP port).  That is, it will bind using INADDR_ANY and port 389.  The -h option may be used to specify LDAP (and other  scheme)  URLs  to
       serve.   For  example,  if slapd is given -h "ldap://127.0.0.1:9009/ ldaps:/// ldapi:///", it will listen on 127.0.0.1:9009 for LDAP, 0.0.0.0:636 for LDAP over TLS, and LDAP over IPC (Unix domain sockets).  Host 0.0.0.0
       represents INADDR_ANY (any interface).  A space separated list of URLs is expected.  The URLs should be of the LDAP, LDAPS, or LDAPI schemes, and generally without a DN or other optional parameters  (excepting  as  dis‐
       cussed below).  Support for the latter two schemes depends on selected configuration options.  Hosts may be specified by name or IPv4 and IPv6 address formats.  Ports, if specified, must be numeric.  The default ldap://
       port is 389 and the default ldaps:// port is 636.
```
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I'd also like to backport this to 16.03 if no one objects.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16148
base-commit: 186a6a207d4a34180569162f3bdf4ec309c9d00c
