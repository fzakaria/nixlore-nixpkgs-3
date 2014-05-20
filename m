From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: fix shell on containers, preserve session
Date: Tue, 20 May 2014 22:52:48 +0000
Message-ID: <2215.c43693606@nixpkgs.nixlore.dev>
In-Reply-To: <2215@nixpkgs.nixlore.dev>
References: <2215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2215#issuecomment-43693606
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker anyway, try spawning your container from within a systemd service instead of from shell. nixos-container works because systemd-nspawn resets the loginuid for the spawned tty. In fact, it does not work if you try systemd-nspawn from your user shell, rather it works as systemd service since it has the capability to reset the loginuid. This is what I've experienced so far with custom containers started with systemd-nspawn.
