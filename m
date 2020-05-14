From: "sgrb" <sgrb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The generated wpa_supplicant.conf should not be world-readable
Date: Thu, 14 May 2020 16:50:00 +0000
Message-ID: <87829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87829
X-GitHub-Login: sgrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
If I specify my wireless networks configuration in networking.wireless.networks, the generated wpa_supplicant.conf has mode 0444 (i.e. it is world-readable). It is bad idea, because it contains potentially sensitive data, such as AP pre-shared keys, private key passwords ets. It shold be readable only by root

**To Reproduce**
Write in configuration.nix:
```
  networking.wireless.enable = true;
  networking.wireless.networks = { 
     "example" = { psk = "example"; };
 };
```
Look at the generated wpa_supplicant.conf mode - it is 0444

**Expected behavior**
It should be 0440 or  0400 (not world-readable)

**Notify maintainers**
@globin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87829
