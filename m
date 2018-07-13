From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Imperative containers broken on 18.03/nixos-unstable
Date: Fri, 13 Jul 2018 18:20:30 +0000
Message-ID: <40355.c404913704@nixpkgs.nixlore.dev>
In-Reply-To: <40355@nixpkgs.nixlore.dev>
References: <40355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40355#issuecomment-404913704
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Making the host nix database writable in the container is a _very_ bad idea, eg.
```
<goibhniu>	LnL: in case you missed it ... I ran `nix-collect-garbage -d` in a container, but it garbage collected everything from the host system :/
<LnL>	euh...
<goibhniu>	I get this error when I try to run nix-channel, or nix-env commands that download stuff. Both in the container and on the host.
<LnL>	like gcroots on the host?
<goibhniu>	yep, I only have access to the programs that are still running, and what's in the store for the container
<LnL>	ok #1 please create an issue for that, this really shouldn't be possible
<goibhniu>	at least I can install stuff from the store that the container uses
<ben>	oh i guess the nix daemon isnt seeing your local env vars
<goibhniu>	I can't look up the issue now, but it's probably because I changed /nix/var/nix/db (or something like that) to rw, to work around an issue.
<ben>	is that how it works
<goibhniu>	oh!
<LnL>	hrm, that might have enabled this yes
<LnL>	containers should only talk to the daemon, not access the db directly AFAIK
goibhniu	thinks there's some env var that can get nix to not use the daemon
<LnL>	well if you make the db writable it'll try to use that directly unless you explicitly set NIX_REMOTE=daemon
<LnL>	container -> nix-cli -> host -> nix-daemon -> db would know about your host's roots, container -> nix-cli -> db won't
```
