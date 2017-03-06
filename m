From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Inconsistent handling of JAVA_HOME across our various java expressions
Date: Mon, 06 Mar 2017 14:21:29 +0000
Message-ID: <23557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23557
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macOS, asking for `jre8` gives me zulu (we should fix that), and it has a setup-hook that sets `JAVA_HOME` to something sensible. On Linux, asking for `jre`, gets you a special JRE output of our OpenJDK package, but that does not have a setup-hook so it never sets `JAVA_HOME`. If you ask for the main output of openjdk, you do get the setup-hook and do get a proper `JAVA_HOME`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23557
