From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: make daemons run as non-root
Date: Sat, 26 May 2018 02:37:14 +0000
Message-ID: <41092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41092
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further to #41017, a number of daemons are currently running as root either through the entire life-time of the daemon or in order to do initialization at start and then dropping privs later. Instead we should use the infrastructure we have available to simply have the daemons run as unprivileged users right from the get-go:

- [ ] apcupsd
- [ ] gitlab
- [ ] graphite
- [x] httpd (apache): https://github.com/NixOS/nixpkgs/pull/85043
- [x] libvirtd, https://github.com/NixOS/nixpkgs/pull/37281
- [ ] lighttpd
- [x] munge
- [x] mysql
- [ ] openvpn

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41092
