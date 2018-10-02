From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 18.09 boot failure
Date: Tue, 02 Oct 2018 15:53:33 +0000
Message-ID: <47637.c426327761@nixpkgs.nixlore.dev>
In-Reply-To: <47637@nixpkgs.nixlore.dev>
References: <47637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47637#issuecomment-426327761
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the video the boot process looks fine, I agree with @vcunat that it's probably an X11 (/DE/WM) problem.

Have you tried to switch to another TTY (e.g. Ctrl+Alt+F2)? Maybe you can login there.
If that doesn't work you could e.g. try to set `services.xserver.autorun = false;` or change `systemd.defaultUnit` (only temporarily to analyze the issue).
