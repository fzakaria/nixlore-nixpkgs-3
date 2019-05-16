From: "MarSoft" <MarSoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `ip rule` not working on ARM64, `sslh.transparent` broken
Date: Thu, 16 May 2019 20:33:37 +0000
Message-ID: <61602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61602
X-GitHub-Login: MarSoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`services.sslh.transparent` is broken. When I enable it, `sslh.service` fails to start.
The failure is caused by `pre-start` and `post-stop` scripts. The former runs `ip rule add fwmark 0x2 table 100`, the latter runs similar `del` command. And turns out that the whole `ip rule` does not work with `IPv4`. `ip -6 rule ...` works fine, but even `ip rule list` fails with the same error as other `ip rule` commands:
```
$ ip rule list
RTNETLINK answers: Address family not supported by protocol
Dump terminated
```

### Steps to reproduce

1. Install NixOS on Aarch64 machine, using mainline kernel.
2. Add the following to `/etc/nixos/configuration.nix`:
```
...
services.sslh = {
  enable = true;
  transparent = true;
};
```
3. Run `nixos-rebuild test`.
4. Observe an error in journalctl logs:
```
May 16 19:30:54 espresso systemd[1]: Starting Applicative Protocol Multiplexer (e.g. share SSH and HTTPS on the same port)...                                                                                       
May 16 19:30:54 espresso dzyi60mw46kjmmpb81ymv6ds58bbgczi-unit-script-sslh-pre-start[21481]: RTNETLINK answers: Address family not supported by protocol                                                            
May 16 19:30:54 espresso systemd[1]: sslh.service: Control process exited, code=exited status=2           
May 16 19:30:54 espresso 5ybdy9hramw8gk9qhy160j73nj1dycyk-unit-script-sslh-post-stop[21491]: RTNETLINK answers: Address family not supported by protocol                                                            
May 16 19:30:54 espresso systemd[1]: sslh.service: Control process exited, code=exited status=2           
May 16 19:30:54 espresso systemd[1]: sslh.service: Failed with result 'exit-code'.
May 16 19:30:54 espresso systemd[1]: Failed to start Applicative Protocol Multiplexer (e.g. share SSH and HTTPS on the same port).                                                                                  
```
5. Try to run the `pre-start` script manually: `sudo bash -xe /nix/store/dzyi60mw46kjmmpb81ymv6ds58bbgczi-unit-script-sslh-pre-start`
6. Observe an error happening after the `ip rule add fwmark 0x2 lookup 100` command.
7. Try the plain `ip rule list` command. It also fails.

Possibly related links:
1. https://superuser.com/questions/1252914/configure-sslh-with-transparent-proxy-support - the same problem under custom Debian OS, no replies
2. https://superuser.com/questions/232807/iproute2-not-functioning-rtnetlink-answers-operation-not-supported - same problem with another `ip rule` command under Gentoo. Solved by changing some kernel options.

I tried to `modprobe` corresponding modules (ones which are available in NixOS, because some of the mentioned options were not compiled at all. Nothing helped.

## Technical details

Hardware: ESPRESSObin v7
```
 - system: `"aarch64-linux"`
 - host os: `Linux 5.1.1, NixOS, 19.03.172604.7cd2e4ebe8c (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172604.7cd2e4ebe8c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61602
