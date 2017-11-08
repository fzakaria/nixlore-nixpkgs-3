From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam games like Stardew Valley fail to start when time.timeZone is not set
Date: Wed, 08 Nov 2017 14:21:06 +0000
Message-ID: <31393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31393
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/229bac0d09077a0f2eb54e5257737fd237917411 is only a partial fix of the problem. When`time.timeZone` is not set and all symlinks are dereferenced, `/etc/localtime` still doesn't exist. It should check the file exists at host, and if it doesn't, we should link to `/etc/zoneinfo/GMT` instead.

This applies at least to Stardew Valley, Press X to Not Die. Probably a few other Unity games. This happens due to Mono bug: https://bugzilla.xamarin.com/show_bug.cgi?id=30360

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31393
