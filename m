From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Concerning logs linked to networking.interfaces.<name?>.tempAddress
Date: Mon, 04 May 2020 11:14:13 +0000
Message-ID: <86761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86761
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The following logs are produced in my server. In particular, the last 2 logs seem to indicates something is wrong.
```
# journalctl SYSLOG_IDENTIFIER=systemd-sysctl -b
-- Logs begin at Fri 2020-01-31 09:26:25 UTC, end at Mon 2020-05-04 11:00:47 UTC. --
May 04 09:38:34 myhostname systemd-sysctl[901]: Not setting net/ipv4/conf/all/rp_filter (explicit setting exists).
May 04 09:38:34 myhostname systemd-sysctl[901]: Not setting net/ipv4/conf/default/rp_filter (explicit setting exists).
May 04 09:38:34 myhostname systemd-sysctl[901]: Not setting net/ipv4/conf/all/accept_source_route (explicit setting exists).
May 04 09:38:34 myhostname systemd-sysctl[901]: Not setting net/ipv4/conf/default/accept_source_route (explicit setting exists).
May 04 09:38:34 myhostname systemd-sysctl[901]: Not setting net/ipv4/conf/all/promote_secondaries (explicit setting exists).
May 04 09:38:34 myhostname systemd-sysctl[901]: Not setting net/ipv4/conf/default/promote_secondaries (explicit setting exists).
May 04 09:38:34 myhostname systemd-sysctl[901]: Couldn't write '2' to 'net/ipv6/conf/eno1/use_tempaddr', ignoring: No such file or directory
May 04 09:38:34 myhostname systemd-sysctl[901]: Couldn't write '2' to 'net/ipv6/conf/eno2/use_tempaddr', ignoring: No such file or directory
```

My configuration have the following values:
-  `networking.interfaces.eno1.tempAddress = "default"`
-  `networking.interfaces.eno2.tempAddress = "default"`
-  `networking.enableIPv6 = true`

**To Reproduce**
N/A

**Expected behavior**
No concerning logs should be produced.

**Additional context**
Maybe issue #75311 has something to do with this.

**Notify maintainers**
@rnhmjoj 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.35, NixOS, 20.09pre-git (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module:
  - networking.interfaces
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86761
