From: "EstalillaJ" <EstalillaJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running pkexec without a graphical agent fails even with falling back onto pkttyagent - polkit-agent-helper-1: error response to PolicyKit daemon: GDBus.Error:org.freedesktop.PolicyKit1.Error.Failed: No session for cookie
Date: Tue, 10 Oct 2017 03:34:19 +0000
Message-ID: <18012.c335350903@nixpkgs.nixlore.dev>
In-Reply-To: <18012@nixpkgs.nixlore.dev>
References: <18012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18012#issuecomment-335350903
X-GitHub-Login: EstalillaJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for tip @CMCDragonkai, saved me some investigation time.

@erlandsona It's probably too late but what he means is you should open two terminals.
In the first terminal run the following command to get its PID.

> `echo $$`

In the second terminal run 

> `pkttyagent --process PID_FROM_STEP_1`

In the first terminal, do whatever you need to do with pkexec.
