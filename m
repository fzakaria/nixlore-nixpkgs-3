From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Thu, 26 Dec 2019 17:00:17 +0000
Message-ID: <76542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the output of "hostname --fqdn" (previously the domain name
was not appended). Additionally it's now possible to use the FQDN.

This works by unconditionally adding two entries to /etc/hosts:
127.0.0.1 localhost
::1 localhost

These are the first two entries and therefore gethostbyaddr() will
always resolve "127.0.0.1" and "::1" to "localhost".
This works because nscd (or rather the nss-files module) returns the
first matching row from /etc/hosts (and ignores the rest).

The FQDN and hostname entries are appended later to /etc/hosts, e.g.:
127.0.0.2 nixos-unstable.test.tld nixos-unstable
::1 nixos-unstable.test.tld nixos-unstable
Note: We use 127.0.0.2 here to follow nss-myhostname (systemd) as close
as possible. This has the advantage that 127.0.0.2 can be resolved back
to the FQDN but also the drawback that applications that only listen to
127.0.0.1 (and not additionally ::1) cannot be reached via the FQDN.
If you would like this to work you can use the following configuration:
```nix
networking.hosts."127.0.0.1" = [
  "${config.networking.hostName}.${config.networking.domain}"
  config.networking.hostName
];
```
Therefore gethostbyname() resolves "nixos-unstable" to the FQDN
(canonical name): "nixos-unstable.test.tld".

Advantages to the previous behaviour:
- The FQDN will now also be resolved correctly (the entry was missing).
- E.g. the command "hostname --fqdn" will now work as expected.

Drawbacks:
- Overrides entries form the DNS (an issue if e.g. `$FQDN` should resolve to the public IP address instead of `127.0.0.1`)
  - Note: This was already partly an issue as there's an entry for `$HOSTNAME` (without the domain part) that resolves to `127.0.1.1` (!= `127.0.0.1`).
- Unknown (could potentially cause other unexpected issues, but special
  care was taken).

Optional TODOs:
- [x] Document this in the changelog (not really optional!)
- [x] `nixos/tests/hostname`: Also check that `127.0.0.1` and `::1` still resolve back to `localhost` as this is apparently required by some applications (see https://github.com/NixOS/nixpkgs/commit/c57892462bf22e537a2cd5ee5e6f88b0b59a2d33)
- [x] Print a warning/error if `networking.hostName` contains a dot: https://github.com/NixOS/nixpkgs/commit/fc7a9b82e30f819f4d08c33995002df1710bb28f
- [x] Investigate edge cases (e.g. FQDN in `/etc/hostname`)

Future improvements:
- Ideally this should be done by `nss-myhostname` (part of systemd) but unfortunately it only returns the hostname without the domain part
  - Update: I've opened https://github.com/systemd/systemd/issues/15894 to see what upstream thinks about this
  - To test this: `getent hosts 127.0.0.2`
  - Also: `nss-myhostname` might be replaced by `nss-resolved` soon (references: https://github.com/systemd/systemd/pull/6231/files, https://github.com/systemd/systemd/issues/1605#issuecomment-149306837, https://github.com/systemd/systemd/blob/v245/TODO#L537) - but: we don't use `nss-resolved` yet
  - Returning the FQDN via `nss-myhostname` would require patching `systemd`: [src/basic/hostname-util.c#L43](https://github.com/systemd/systemd/blob/v245/src/basic/hostname-util.c#L43) or maybe better only `gethostname_malloc()` in `src/nss-myhostname/nss-myhostname.c`
    - `uname --nodename` corresponds to `sysctl kernel.hostname` which we could change but it shouldn't contain the domain part [admin-guide/sysctl/kernel.html#domainname-hostname](https://www.kernel.org/doc/html/latest/admin-guide/sysctl/kernel.html#domainname-hostname)

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76542
base-commit: 6d923b36cda58dfa0c3c8fc712095c2b3df64598
