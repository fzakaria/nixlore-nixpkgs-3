From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System switching overwrites user-set autorepeat
Date: Thu, 25 Feb 2016 14:36:15 +0000
Message-ID: <9364.c188812740@nixpkgs.nixlore.dev>
In-Reply-To: <9364@nixpkgs.nixlore.dev>
References: <9364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9364#issuecomment-188812740
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right, here’s my log (reversed, sorry):

```
Feb 25 15:33:17 katara systemd[1]: autorepeat.service: Failed with result 'exit-code'.
Feb 25 15:33:17 katara systemd[1]: autorepeat.service: Unit entered failed state.
Feb 25 15:33:17 katara systemd[1]: Failed to start Keyboard autorepeat rate.
Feb 25 15:33:17 katara systemd[1]: autorepeat.service: Main process exited, code=exited, status=1/FAILURE
Feb 25 15:33:17 katara audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=autorepeat comm="systemd" exe="/nix/store/44pk6l5hcj0g97l1zifvkkxlyn9m7ijq-syst
Feb 25 15:33:17 katara xset[854]: /nix/store/pmw54459nrxwq333iay8jpxsiz9rw033-xset-1.2.3/bin/xset:  unable to open display ":0"
```

It’s the old xserver stuff. It needs the `DISPLAY` envvariable set.
