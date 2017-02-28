From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kio: Information Leak when accessing https when using a malicious PAC file
Date: Tue, 28 Feb 2017 19:20:35 +0000
Message-ID: <23292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23292
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The versions of `kio` and `kdelibs` in Nixpkgs are affected by [this](https://www.kde.org/info/security/advisory-20170228-1.txt) security advisory. Affected systems may leak sensitive information from HTTPS URLs. Patches are available; at least we need to patch the `unstable` and `release-17.03` branches. It would probably be advisable to patch `release-16.09` as well.

ATTN @grahamc 
I will deal with this when I have a chance, but as patches are readily available you may want to take a look if you have time before I do.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23292
