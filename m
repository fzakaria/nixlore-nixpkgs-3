From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] flexget: Updated to 1.2.161, with additional dependancies added.
Date: Fri, 15 Aug 2014 13:24:49 +0000
Message-ID: <3612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3612
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also made deluge plugin support conditional on deluge being installed, and added similar conditional support for the transmission plugin.

The package only builds for python 2.7; the pypy, 2.6, 3.3 and 3.4 builds all fail. They fail to build dependencies of flexget that were not updated in this commit. Either flask or sqlalchemy fail to build.

Also FlexGet has no stable releases as far as I could tell, this is the latest pypi version, limited testing revealed no obvious issues.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3612
base-commit: d612cbdccfc10ec2db649545ca10c23bacbb0e30
