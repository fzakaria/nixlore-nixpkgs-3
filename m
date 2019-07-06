From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd confinement tries to create /usr directory and logs an error
Date: Sat, 06 Jul 2019 19:04:03 +0000
Message-ID: <64392.c508947300@nixpkgs.nixlore.dev>
In-Reply-To: <64392@nixpkgs.nixlore.dev>
References: <64392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64392#issuecomment-508947300
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neverminddddd.  I'm confusing `/usr/lib` and `/var/lib` in my head.   The `StateDirectory` stuff _does_ work.  However, for some reason `systemd` insists on trying to `mkdir /usr` when it doesn't exist and then it fails (but the unit still succeeds, it just logs a message). Which is a totally different issue. I'll rename the issue accordingly

I also changed the toplevel description.
