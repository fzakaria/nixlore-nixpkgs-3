From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/transmission: Allow others to read the directory
Date: Mon, 20 Jan 2020 16:47:08 +0000
Message-ID: <78113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78113
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Directory mode 755 is standard for running services. Without this,
`downloadDirPermissions` can't work since other users can't even
look inside the main transmission directory

###### Things done
- [x] Checked that this indeed changes the directory permissions and allows e.g. users in the transmission group to access the download directory

Ping @dsg22 @wizeman @Lassulus

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78113
base-commit: bd5a5968682f5d9d4953219d2d92cfb96add9c06
