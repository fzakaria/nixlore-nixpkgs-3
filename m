From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Make local udev rules higher prioritized
Date: Wed, 17 Feb 2016 01:57:50 +0000
Message-ID: <13059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13059
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've spent some time debugging why wouldn't my udev rule work until I noticed that the rules won't apply because some other ones later override them. I wouldn't expect that user-defined rules would be overridden by anything. This could be changed by naming rules' files `99-local.{rules,hwdb}` which I did and it fixed my issue. I don't have good knowledge of udev so this might not actually be a good idea. cc @edolstra as one who reviewed my udev changes before.

EDIT: added some sense -- I shouldn't make PRs laaate in the night ^^".

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13059
base-commit: deae4eff7b837a51699a10e499c3dc7311fd3ef1
