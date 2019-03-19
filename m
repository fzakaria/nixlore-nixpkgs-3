From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: monitoring-plugins missing some binaries
Date: Tue, 19 Mar 2019 21:26:41 +0000
Message-ID: <57919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57919
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When monitoring-plugins compiles it does not compile several binaries. I noticed at least the following were missing:
- check_dbi
- check_dig
- check_dhcp
- check_mysql
- check_mysql_query
- check_nagios
- check_procs

### Steps to reproduce
Run nix-shell -p monitoring-plugins and notice how the commands mentioned above don't exist.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.105, NixOS, 18.09.2337.5d972dd2c94 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2337.5d972dd2c94, nixos-unstable-19.09pre172943.da1a2b1eeaf"`
 - channels(aaron): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

ping @thoughtpolice and @relrod as the listed maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57919
