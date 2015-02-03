From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/22] Go packages, buildGoPackage
Date: Tue, 03 Feb 2015 17:16:50 +0000
Message-ID: <6119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6119
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on PR #4222 , also ported ngrok, didn't test it but the binaries run. cc @iElectric are you fine with this kind of build? 

@ehmry I've added $makeFlags to go install call, maybe improper but it's ok for now I think. Also added go13Packages and go14Packages. Removed the crypto package, confirming it's broken with recent go versions.

Build with `nix-build -A ngrok`.

Packages to port:
- [x] bosun
- [x] pond
- [x] gox
- [x] etcdctl
- [x] gocode
- [x] golint
- [x] gotags
- [x] go-repo-root
- [ ] packer (uses gox)
- [ ] consul (uses ruby in the build)
- [x] etcd
- [x] influxdb-backup
- [x] nsq
- [x] serfdom
- [x] go-mtpfs
- [x] go-bindata
- [x] ngrok
- [x] flannel
- [x] syncthing
- [ ] kubernetes (quite custom build)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6119
base-commit: f21e9f06703667c2a07661db80ea6861e8debd8e
