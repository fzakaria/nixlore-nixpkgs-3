From: "saikhurana98" <saikhurana98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running pkexec without a graphical agent fails even with falling back onto pkttyagent - polkit-agent-helper-1: error response to PolicyKit daemon: GDBus.Error:org.freedesktop.PolicyKit1.Error.Failed: No session for cookie
Date: Sun, 14 Apr 2024 06:19:28 +0000
Message-ID: <18012.c2053927994@nixpkgs.nixlore.dev>
In-Reply-To: <18012@nixpkgs.nixlore.dev>
References: <18012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18012#issuecomment-2053927994
X-GitHub-Login: saikhurana98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for tip @CMCDragonkai, saved me some investigation time.
> 
> @erlandsona It's probably too late but what he means is you should open two terminals. In the first terminal run the following command to get its PID.
> 
> > `echo $$`
> 
> In the second terminal run
> 
> > `pkttyagent --process PID_FROM_STEP_1`
> 
> In the first terminal, do whatever you need to do with pkexec.


my god, this saved me. Thanks a ton man @EstalillaJ 
I'm running this on a raspberry pi, is there a way to automate this since i need to for a service that auto spawns on boot?
