From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_nixos/systemd:_Explicitly_put_default_path_packages?= =?utf-8?q?_after_othe=E2=80=A6?=
Date: Mon, 06 Jan 2020 15:07:04 +0000
Message-ID: <77088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77088
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This fixes the dhcpcd issue in https://github.com/NixOS/nixpkgs/issues/76969, which was exposed by https://github.com/NixOS/nixpkgs/pull/75031 introducing changes in the module ordering and therefore option ordering too.

The dhcpcd issue would also be fixable by explicitly putting
dhcpcd's paths before others, however it makes more sense for systemd's
default paths to be after all others by default, since they should only
be a fallback, which is how binary finding will work if they come after.

Ping @demokritos @izuk @karolchmist 

###### Things done

- [x] Tested that this actually fixes the issue (checking `cat /etc/resolv.conf`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77088
base-commit: e11aab83403b665fff34fb3e84b1683773184604
