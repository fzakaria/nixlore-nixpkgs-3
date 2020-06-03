From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.8.31p1 -> 1.9.0
Date: Wed, 03 Jun 2020 00:31:46 +0000
Message-ID: <88768.c637885227@nixpkgs.nixlore.dev>
In-Reply-To: <88768@nixpkgs.nixlore.dev>
References: <88768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88768#issuecomment-637885227
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some potentially important changes from https://www.sudo.ws/stable.html#1.9.0:

> * The command line arguments in the SUDO_COMMAND environment variable are now truncated at 4096 characters. This avoids an Argument list too long error when executing a command with a large number of arguments. Bug #923 and Debian bug #596631. 

The change to now silently truncate feels a bit odd (e.g. potentially not a good idea, as silent truncation almost always is), I've asked for clarificaiton in https://bugzilla.sudo.ws/show_bug.cgi?id=923#c6.

Other potentially relevant behaviour changes mentioned:

> * For sudo -i, if the target user's home directory does not exist, sudo will now warn about the problem but run the command in the current working directory. Previously, this was a fatal error. Debian bug #598519. 
> * Sudo command line options that take a value may only be specified once. This is to help guard against problems caused by poorly written scripts that invoke sudo with user-controlled input. Bug #924.
