From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: busybox installs all applets as symlinks by default
Date: Tue, 20 Dec 2016 01:29:30 +0000
Message-ID: <10716.c268128115@nixpkgs.nixlore.dev>
In-Reply-To: <10716@nixpkgs.nixlore.dev>
References: <10716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10716#issuecomment-268128115
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is still present for me. Commands such as nix-env -qa .\* or systemctl status connman still yield the following error:

`systemctl` status connman
less: invalid option -- 'R'
BusyBox v1.24.2 () multi-call binary.

Usage: less [-EIMmNSh~] [FILE]...

View FILE (or stdin) one screenful at a time

	-E	Quit once the end of a file is reached
	-I	Ignore case in all searches
	-M,-m	Display status line with line numbers
		and percentage through the file
	-N	Prefix line number to each line
	-S	Truncate long lines
	-~	Suppress ~s displayed past EOF`
This occurres with busybox 1.24.2 and with version 1.25.1 as well.
