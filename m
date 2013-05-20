From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] munin: add missing dependencies
Date: Mon, 20 May 2013 17:16:04 +0000
Message-ID: <546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add needed dependencies:
  coreutils, python, ruby, java and several Perl modules (Time::HiRes
  1.9.724 is no longer available, bump to 1.9725)
- Use sha256 instead of md5 (more secure)
- Wrap munin perl scripts so they find their dependencies at runtime
- Rework meta description attributes.

FIXME/TODO: munin is still not usable; it tries to write log files and
web graphs to its installation path.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/546
base-commit: b6b9366b7b49a20ff36133ad4f5af1accf8fdad6
