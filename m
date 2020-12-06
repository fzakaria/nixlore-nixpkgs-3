From: "gleventhal" <gleventhal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSH login delayed by 25 seconds with pam_systemd(sshd:session): Failed to create session: Connection timed out
Date: Sun, 06 Dec 2020 01:32:59 +0000
Message-ID: <30348.c739441090@nixpkgs.nixlore.dev>
In-Reply-To: <30348@nixpkgs.nixlore.dev>
References: <30348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30348#issuecomment-739441090
X-GitHub-Login: gleventhal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's the dbus timeout.  It's 25 seconds.  You can reduce it using a limit stanza under /etc/dbus* and SSH will login faster when the dbus is under load.
