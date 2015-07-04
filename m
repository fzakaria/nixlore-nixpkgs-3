From: "telotortium" <telotortium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] subsonic: init at 5.2.1
Date: Sat, 04 Jul 2015 06:48:29 +0000
Message-ID: <8629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8629
X-GitHub-Login: telotortium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a package and NixOS service for the [Subsonic media streamer](http://subsonic.org), version 5.2.1, by downloading its tarball from the Sourceforge download link on the Subsonic site. The tarball includes a wrapper script to pass the right Java arguments to the server, but I've decided to run the server directly as a systemd service without the wrapper to remove the need to run it as a forking service and to more easily capture the server's logging output on standard error for the journal. I've tested this by installing and running it on my own system.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8629
base-commit: c61d048427719d6e0c131f58825331df0a9d4ccc
