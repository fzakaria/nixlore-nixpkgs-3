From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] rsnapshot service: Avoid package rebuild, create+use /etc/rsnapshot.conf
Date: Thu, 12 Nov 2015 16:05:49 +0000
Message-ID: <10988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10988
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing things this way seems a lot more sensible to me - it avoids an unnecessary package rebuild, and you can use commands like `rsnapshot configtest` and `rsnapshot du` without having to refer to `/etc/crontab` to determine the correct `rsnapshot` binary to use to do so...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10988
base-commit: 300e495101245ac3b711415aa8fbb278573cd278
