From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] passwordFile: update description
Date: Thu, 23 Oct 2014 03:03:39 +0000
Message-ID: <4631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4631
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the description of passwordFile because if you do not define a full path to the passwordFile you can easily lock out yourself from the system.

e.g.:

configuration.nix is in /etc/nixos/configuration.nix
password file is in /etc/nixos/pwd.root

mutableUsers=false;
passwordFile="./pwd.root";

nixos-rebuild does it's job because it can find the path defined in passwordFile but on next reboot the file isn't accessible. This took me a while to figure out because my SSD is booting so fast that i couldn't read the error message thast the file couldn't be found.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4631
base-commit: da77d9f409ef74f5726b2326896d7484ba68ba19
