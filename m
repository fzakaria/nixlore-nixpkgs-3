From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] flashplayer: 11.2.202.626 -> 11.2.202.632 APSB16-25
Date: Thu, 14 Jul 2016 09:51:04 +0000
Message-ID: <16947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16947
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://helpx.adobe.com/security/products/flash-player/apsb16-25.html

https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4172
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4173
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4174
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4175
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4176
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4177
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4178
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4179
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4180
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4181
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4182
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4183
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4184
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4185
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4186
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4187
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4188
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4189
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4190
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4217
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4218
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4219
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4220
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4221
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4222
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4223
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4224
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4225
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4226
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4227
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4228
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4229
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4230
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4231
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4232
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4233
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4234
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4235
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4236
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4237
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4238
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4239
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4240
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4241
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4242
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4243
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4244
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4245
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4246
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4247
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4248
https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2016-4249

lol what a sieve :D
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16947
base-commit: f745e02510bb05aa199783155dc278949d65aa9b
