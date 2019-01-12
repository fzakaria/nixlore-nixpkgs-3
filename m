From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: problems with colorful emoji fonts
Date: Sat, 12 Jan 2019 23:22:15 +0000
Message-ID: <53139.c453788766@nixpkgs.nixlore.dev>
In-Reply-To: <53139@nixpkgs.nixlore.dev>
References: <53139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53139#issuecomment-453788766
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  There is also /etc/fonts/2.11 which seems to be read by many (all?) applications judging from strace.

The format of Fontconfig files changed in version 2.11. In order to maintain backwards compatibility, NixOS and Nixpkgs use `/etc/fonts/2.11` for new-format configuration files, and `/etc/fonts/` for legacy support. Each package in `confPackages` needs to provide both sets of files; they are probably identical, in which case it should be safe to link them.
