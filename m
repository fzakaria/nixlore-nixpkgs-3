From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eudev: 3.3.1 -> 3.3.2
Date: Tue, 22 Dec 2026 02:46:44 +0000
Message-ID: <603284.c7934812725@nixpkgs.nixlore.dev>
In-Reply-To: <603284@nixpkgs.nixlore.dev>
References: <603284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603284#issuecomment-7934812725
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c I think this is a limitation of nixpkgs-review-gha. According to the logs, the installPhase fails at bwrap with "setting up uid map: Permission denied", so there are probably some restrictions on user namespaces on the runner.

That said, eudev doesn't seem to be needed specifically. Only vtune-gui.bin links libudev.so.1, and udev (systemdLibs) should work just as well, since systemd-minimal-libs is already in the toolkit closure. @balsoft @kilyanni What do you think?
