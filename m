From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Android_studio_can=E2=80=99t_open_docs_in_external_browser_b/c_?= =?utf-8?q?of_FHSenv?=
Date: Mon, 18 Sep 2017 01:21:37 +0000
Message-ID: <29513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29513
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Android Studio uses an FHS env to make binaries work that are downloaded after the fact.
This also means that

1) `PATH` is crippled
2) The X server is not visible.
3) Chromium cannot access it’s suid wrappers when executed and crashes. This can be validated from the terminal inside Android Studio.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29513
