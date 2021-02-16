From: "jas8522" <jas8522@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSH login delayed by 25 seconds with pam_systemd(sshd:session): Failed to create session: Connection timed out
Date: Tue, 16 Feb 2021 16:38:07 +0000
Message-ID: <30348.c779958925@nixpkgs.nixlore.dev>
In-Reply-To: <30348@nixpkgs.nixlore.dev>
References: <30348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30348#issuecomment-779958925
X-GitHub-Login: jas8522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using CentOS 8.3, I was encountering this issue on multiple servers. A totally unrelated issue had me install polkit to repair that glitch. Given that polkit regulates user permissions and this delay is connected to systemd-logind, I thought perhaps there's a connection and installed polkit on each of the servers with this issue and the problem is now fixed. Hope this might help others.

Note: I had prevously tried the solutions above (installing nscd, and restarting systemd-logind) but neither had fully resolved it (the restart of systemd-logind temporarily fixed it until maybe 24 hours later). It has now been 48 hours since installation of polkit and issue has not returned.
