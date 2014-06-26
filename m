From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/sshd: drop mode from auth keys file. Closes #2559
Date: Thu, 26 Jun 2014 08:18:26 +0000
Message-ID: <3093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3093
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mode was 0444 for ssh keys, and the files in nix store are 444 already. Except the group is nixbld instead of root. Removing the mode, the etc script creates a link to /etc/static.
Haven't tested whether sshd refuses to read symbolic links.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3093
base-commit: d528344542c1f16b8eb2eb7df45a033c4296a005
