From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openfortivpn: 1.2.0 -> 1.3.0
Date: Sun, 26 Feb 2017 15:04:31 +0000
Message-ID: <23215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23215
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update openfortivpn from 1.2.0 to 1.3.0

###### Things done
- Built on platform(s)
   - [X] NixOS
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I tried this and I can connect to my company vpn just fine. There is one issue though: after closing the tunnel again there is some garbage appended to my `/etc/resolv.conf`:
```
^S^]AddTrust Exte<91>
```
The string `AddTrust` does not even seem to occur in the openfortivpn code base and googling for it does not seem to yield anything useful. Does anyone have an idea what this might be?

*Edit*: upstream ticket is [here](https://github.com/adrienverge/openfortivpn/issues/103)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23215
base-commit: ec47fac2c3d1a7e30cf403b88c3b6e34f83a7a68
