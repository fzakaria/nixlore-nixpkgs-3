From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ecryptfs: mount: No such file or directory
Date: Sat, 26 Jan 2019 22:35:31 +0000
Message-ID: <27574.c457871746@nixpkgs.nixlore.dev>
In-Reply-To: <27574@nixpkgs.nixlore.dev>
References: <27574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27574#issuecomment-457871746
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The root cause, per [this Debian bug report](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=870126) is that the user keyring is not linked to the session keyring. I don't know where that linking should normally occur, or why it does not, but for now I can work around the issue by running `keyctl link @u @s` using `keyctl` from `keyutils` before `ecryptfs-mount-private`.
