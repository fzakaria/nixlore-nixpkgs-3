From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] Update cups to 2.0.2
Date: Fri, 01 May 2015 12:38:51 +0000
Message-ID: <7654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7654
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the second attempt to update cups to the latest version. I've tested these changes on my machine and it works fine.

This also solves my issue in detecting remote printers via DNSSD. It doesn't suffice to build `cups-filters` (`cups-browsed`) with DNSSD support. We need to build cups with DNSSD support as well. Otherwise the detected printers won't show up in the web interface.
- update to 2.0.2
- rename `cups.service` to `cupsd.service` because it's the official name and it makes it simpler to reuse official systemd service files thanks to 179acfb664ed06519ac515eada7bbef677cbee87
- refactor meta attributes, remove deprecated config options from cupsd.conf, ...

However, there is still a strange problem with our printing test (already mentioned in #7083 by @vcunat):
```
nix-build nixos/tests/printing.nix
[...]
client: exit status 0
client: must succeed: lpstat -a
client: exit status 0
client: must succeed: lpstat -h server -a
client: exit status 0
error: Died at (eval 13) line 21, <__ANONIO__> line 256.
Died at (eval 13) line 21, <__ANONIO__> line 256.
cleaning up
killing client (pid 4437)
killing server (pid 4447)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-printing.drv-0/vde1.ctl': Directory not empty
builder for ‘/nix/store/q1kvd0km864cr5cd790x3yki4z5j39qj-vm-test-run-printing.drv’ failed with exit code 255
error: build of ‘/nix/store/q1kvd0km864cr5cd790x3yki4z5j39qj-vm-test-run-printing.drv’ failed
```
```
      $client->succeed("lpstat -a") =~ /DeskjetRemote accepting requests/ or die;
      $client->succeed("lpstat -h server -a") =~ /DeskjetLocal accepting requests/ or die;
```
The second line let our test fail. If I replace `/DeskjetLocal accepting requests/` with `/DeskjetRemote accepting requests/` (like one line above) then the test doesn't fail. I don't understand the problem here because if I run this test manually then the output looks good to me. It should work.

I think this is a Perl related issue or something like that? Any idea?

CC: @wkennington @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7654
base-commit: 28a9f86061a9651c9ea61fcd430e665f327d0f76
