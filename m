From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sudo: preserve $MODULE_DIR
Date: Sat, 27 Dec 2014 08:09:45 +0000
Message-ID: <5466.c68172140@nixpkgs.nixlore.dev>
In-Reply-To: <5466@nixpkgs.nixlore.dev>
References: <5466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5466#issuecomment-68172140
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, setting env var on the command line works for my user because it is in the wheel group, which has "SETENV: ALL" applied to it. If another rule is added after this (via sudo.extraConfig), to allow a specific user to run a specific command, it will be used instead. And then you get the "sudo: sorry, you are not allowed to set the following environment variables" message. Well, unless you added "SETENV:" on that custom command. (Just checked man sudoers; it's the last match that counts, which is not necessarily the most specific match.)
> 
> I'm getting the feeling that you feel this is the security issue, that MODULE_DIR is still allowed through? I'm not sure I agree that it's an issue, but I see your point.

@edolstra asked of security implications, I explained the attack
scenarios.

> So, do we drop the $MODULE_DIR patch in modprobe and hardcode a few dirs instead? (/lib/modules, /run/current-system/...)
> 
> IMHO, if you (as sysadmin) trust users to run modprobe with sudo, you trust them to not do something stupid with $MODULE_DIR.

I may trust users to modprobe exotic filesystems so they can mount their
USB HDDs, but not preferably not untrusted network protocols (which
seem to have remote DoS problems quite often) and definitely not
self-compiled «give me root» modules.

I can implement it either by specifying allowed modprobe arguments, or
by writing a shell script that checks the arguments. 

On NixOS both methods currently require remembering about MODULE_DIR and
doing something about it — which is not that bad.

The proposed change would make the first — the simplest — method work 
but with a security risk. From security point of view this is the worst
situation — making it easy to make hard-to-see security problem.

> Hm... what about "sudo insmod" then? It takes a filepath... :-)

Just for the record: I do know how to write secure «sudo insmod»
permission by listing all the allowed argument lists to insmod.
