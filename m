From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd units associated with packages don't get picked up
Date: Sun, 04 Nov 2018 16:12:35 +0000
Message-ID: <42434.c435682632@nixpkgs.nixlore.dev>
In-Reply-To: <42434@nixpkgs.nixlore.dev>
References: <42434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42434#issuecomment-435682632
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing packages with `nix-env` already adds plenty of data files that get picked up by the system, since `~/.nix-profile` is in `XDG_DATA_DIRS`. This seems fine to me, and I don't see why systemd user units are any different. They're self-contained, will reference executables in the nix store (which is fine), and are isolated to that user.

Looking at it again, the problem is actually about installing the files in the right place. We actually do install the files at the moment, but they end up in `~/.nix-profile/lib/systemd/user` or `/run/current-system/sw/lib/systemd/user`, and those `lib` folders aren't in `XDG_DATA_DIRS` (which for us is the `share` subdirectory). Not entirely sure what should be done about that other than putting the `lib` subdir in `XDG_DATA_DIRS`, which seems wrong. (This is noted in the linked issue)
