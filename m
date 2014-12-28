From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd-journal-gatewayd: add systemd-journal group
Date: Sun, 28 Dec 2014 06:56:15 +0000
Message-ID: <5486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5486
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when option `services.journald.enableHttpGateway` is set, the web interface doesn't show any entries and outputs an error:
![shot-2014-12-28_06-41-09](https://cloud.githubusercontent.com/assets/854770/5563245/ad5f4d36-8e64-11e4-939d-5e1d8cfdce13.jpg)

with this fix it now shows everything, like it should and like the comment says, this should be default, but its not, maybe there was some day... because for some users, like for @offlinehacker , web interface works without this modification - the `setfacl -m ...` command does not remove the ACL rules, but it just adds or modifies them as the -m means, therefore something could added in the past ACL rule and now it does not or something.

PS: if it does not work for you, maybe `setfacl --recursive ...` is missing for you so that rules are applied to all of the sub-folders and files, I just removed the `/var/log/journal` and ran rebuild, because the activation script creates it, if does not exist.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5486
base-commit: fb3f5fc7dbbcf98270950fb54d05331d1a739d37
