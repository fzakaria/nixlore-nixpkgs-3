From: "bchallenor" <bchallenor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd resolved's resolvconf compatibility is broken
Date: Sat, 26 Jan 2019 09:51:49 +0000
Message-ID: <54617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54617
X-GitHub-Login: bchallenor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd's resolvectl has a compatibility mode for resolvconf, if resolvectl is invoked via a symlink with that name. (resolvconf is usually provided by openresolv. It is used by e.g. vpnc and wireguard to add and remove nameservers.)

This is a [pretty new feature](https://github.com/systemd/systemd/issues/7202), though, and it is broken in the nixpkgs systemd fork. The bug is an [upstream issue](https://github.com/systemd/systemd/issues/9423) that has since been [fixed](https://github.com/systemd/systemd/commit/5a01b3f35d7b6182c78b6973db8d99bdabd4f9c3).

The fix we need is in fact [already cherry picked](https://github.com/NixOS/systemd/commit/d943caddd03db343e2f3217da40bf5754b865e11) into the nixos systemd repo, and it was briefly live before we switched to the Debian systemd patches. I can confirm that pinning to a [version](https://github.com/NixOS/nixpkgs/commit/a7912ecc85af6cd9091eb913a114a08baf5312e6) of nixpkgs that includes this commit fixes the issue - the problem is that these patches were reverted in favour of the Debian ones. 

Is there any way to get this fix into nixpkgs again, or do we have to wait until v240?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54617
