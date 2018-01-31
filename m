From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 4.15 breakage tracking
Date: Wed, 31 Jan 2018 15:38:49 +0000
Message-ID: <34459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34459
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly to track / ensure folks are aware of the issue.  Haven't tried chasing down patches/fixes/updates for these yet.

* [ ] linuxPackages_4_15.nvidiaPackages.beta
* [ ] linuxPackages_4_15.nvidiaPackages.legacy_340
* [ ] linuxPackages_4_15.nvidiaPackages.legacy_304
* [ ] linuxPackages_4_15.nvidiaPackages.legacy_173
* [x] linuxPackages_4_15.nvidiaPackages.stable
* [x] linuxPackages_4_15.spl (ZFS!)
* [x] linuxPackages_4_15.virtualbox
* [ ] linuxPackages_4_15.virtualboxGuestAdditions

-------

Test command:
```
$ nix build '(with (import ./. {}).linuxPackages_4_15; [ nvidiaPackages spl virtualbox virtualboxGuestAdditions zfs zfsUnstable ])'
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34459
