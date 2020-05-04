From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: network-setup.service failed during boot with RTNETLINK answers: Network is down
Date: Mon, 04 May 2020 03:02:48 +0000
Message-ID: <86711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86711
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

On a host with static networking, the `network-setup` service failed during boot with the following error:
```
May 04 04:00:44 host1 zdb7ar17yd7jfshpvnw62ask04iz6sx4-unit-script-network-setup-start[2604]: RTNETLINK answers: Network is down
May 04 04:00:44 host1 systemd[1]: network-setup.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
```
**Expected behavior**

The `network-setup.service` systemd unit should not fail during boot.

**Additional context**

My `network-setup.service` unit has the following contents:
```
[Unit]
After=network-pre.target systemd-udevd.service systemd-sysctl.service
Before=network.target shutdown.target
ConditionCapability=CAP_NET_ADMIN
Conflicts=shutdown.target
DefaultDependencies=false
Description=Networking Setup
PartOf=network-addresses-enp2s0.service
Wants=network.target

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/yyx02r3bp750h1r06637wbahnrfvngvl-glibc-locales-2.30/lib/locale/locale-archive"
Environment="PATH=(...)"
Environment="TZDIR=/nix/store/0mpmbpxhads74gchcs5nwxsl2im66g9a-tzdata-2019c/share/zoneinfo"

ExecStart=/nix/store/zdb7ar17yd7jfshpvnw62ask04iz6sx4-unit-script-network-setup-start 
RemainAfterExit=true
Type=oneshot
```
The `ExecStart` script has the following contents:
```
#! /nix/store/9si14qjcz8072c0v42zbkglq08s2cg04-bash-4.4-p23/bin/bash -e
# Set the static DNS configuration, if given.
/nix/store/b6lyc2fbjik0sq2jkjhfa927z1lkx05q-openresolv-3.10.0/sbin/resolvconf -m 1 -a static <<EOF
domain example.com
nameserver 127.0.0.1
EOF

# Set the default gateway.
ip route replace 192.168.1.1 dev enp2s0  proto static
ip route replace default  via "192.168.1.1"  dev enp2s0 proto static
```
It seems that it was the first `ip route` command that failed, probably due to `enp2s0` still being down while booting.

AFAICT this happened due to a race condition between the `network-setup.service` and the `sys-subsystem-net-devices-enp2s0.device` systemd units, i.e. `network-setup` seems to run before the device is up, although I haven't tested this theory.

**Notify maintainers**
Not sure who I should notify, but I guess @nh2, @domenkozar, @fpletz, @aszlig and @basvandijk should know something due to 07e0c0e0a2f237639600f2a0d62f6eac748b1e6e.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.38, NixOS, 20.03.git.020b2319a0a (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - nixpkgs: `/nixdev/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
  - nixos/modules/tasks/network-interfaces-scripted.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86711
