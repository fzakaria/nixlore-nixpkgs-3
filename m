From: "guillaumekoenig" <guillaumekoenig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Terminal broken under NixOS-17.09.2826.5141f28405e
Date: Fri, 02 Feb 2018 09:20:25 +0000
Message-ID: <34364.c362531248@nixpkgs.nixlore.dev>
In-Reply-To: <34364@nixpkgs.nixlore.dev>
References: <34364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34364#issuecomment-362531248
X-GitHub-Login: guillaumekoenig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into the same issue while installing a linux nixos 17.09 from start. `sudo nix-store --repair-path /nix/store/609zdpfi5kpz2c7mbjcqjmpb4sd2y3j4-ncurses-6.0-20170902` followed by `sudo nixos-rebuild switch` fixed it for me (there might need to be a change for rebuild to be effectful). It forces a redownload of ncurses from one of the cache servers.

Like @chisui suggested `~nix~case~hack~` appears in archive.cc which handles nar files, archives from binary cache servers. The above "fix" suggests there is something going on with some of the binary cache servers. It looks like a version targeting OS X is retrieved by a linux NixOS (`~nix~case~hack~` is flagged to the apple platform in archive.cc).
