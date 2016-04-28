From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-agent module: run in foreground as upstream recommends
Date: Thu, 28 Apr 2016 09:18:27 +0000
Message-ID: <14994.c215362621@nixpkgs.nixlore.dev>
In-Reply-To: <14994@nixpkgs.nixlore.dev>
References: <14994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14994#issuecomment-215362621
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this because it's not an improvement. `Type=simple` is worse than `Type=forking` if the latter forks after reaching readiness, which is the case for `ssh-agent` (I just checked the source). In fact `Type=simple` is almost never a good idea because of the race condition it introduces. The critical postcondition of a systemd service is that when it reached "started" stage, it's ready to accept connections. Otherwise units or scripts that depend on the service will fail randomly, e.g.

```
systemctl --user start ssh-agent
ssh-add ...
```

With `Type=simple`, the latter call will fail randomly, so you'd have to introduce a loop to wait for readiness. And of course that loop will hang forever if the service dies in the meantime.

What _would_ be an improvement is to add a one-line patch to ssh-agent to call `sd_notify()` at the appropriate time, or (more complicated) support socket activation.
