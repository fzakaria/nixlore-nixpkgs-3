From: "egianotti" <egianotti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running pkexec without a graphical agent fails even with falling back onto pkttyagent - polkit-agent-helper-1: error response to PolicyKit daemon: GDBus.Error:org.freedesktop.PolicyKit1.Error.Failed: No session for cookie
Date: Thu, 04 Nov 2021 17:10:20 +0000
Message-ID: <18012.c961245793@nixpkgs.nixlore.dev>
In-Reply-To: <18012@nixpkgs.nixlore.dev>
References: <18012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18012#issuecomment-961245793
X-GitHub-Login: egianotti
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

Life saver!
