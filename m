From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: physlock doesn't automatically lock, because it lost the -u option
Date: Thu, 23 Feb 2017 00:06:44 +0000
Message-ID: <21935.c281846899@nixpkgs.nixlore.dev>
In-Reply-To: <21935@nixpkgs.nixlore.dev>
References: <21935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21935#issuecomment-281846899
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm encountering this issue as well, after switching from 16.09 to unstable.  You say "automatically lock"--can it still be invoked manually somehow? My normal use-case is running 'physlock' before leaving, which doesn't seem to work anymore.

journalctl contains the following:

```
Feb 22 18:02:51 trypticon physlock-start[21252]: /nix/store/2qqn8dn9bgr73j7ngalkgppfbv8nca73-physlock-v0.5/bin/physlock: invalid option -- 'u'
Feb 22 18:02:51 trypticon physlock-start[21252]: usage: physlock [-dhLlmsv]
Feb 22 18:02:51 trypticon systemd[1]: physlock.service: Control process exited, code=exited status=1
Feb 22 18:02:51 trypticon systemd[1]: Failed to start Physlock.
```
