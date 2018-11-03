From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd timers can result in changed services not being restarted reliably
Date: Sat, 03 Nov 2018 18:40:41 +0000
Message-ID: <49415.c435611241@nixpkgs.nixlore.dev>
In-Reply-To: <49415@nixpkgs.nixlore.dev>
References: <49415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49415#issuecomment-435611241
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so some more info:

I have an rsync job with a systemd timer; the rsync job service `Requires = consul.service`.

Involved are: `consul.service`, `cdn-rsync.service`, `cdn-rsync.timer`.

See https://gist.github.com/nh2/be476d7ce3466ea5b92dfbc39b235770 for their contents.

It seems like at least for one of the _"2 out of 7 machines"_ (the other one doens't run a timer, so there it's totally unclear to me so far), the `deploy` not getting the new consul started correctly is dependent on what those timers do.

@arianvp and me know from observing systemd (https://github.com/systemd/systemd/issues/10626) that a timer with `OnActiveSec=` or `OnUnitActiveSec=`, will, contrary to expectations of people on the `#systemd` IRC channel, immediately restart the service when it goes down.

I suspect that what happens is this:

* `switch-configuration` does `systemctl stop consul.service`
* That stops `cdn-rsync.service`; the timer immediately restarts it, and this immediately brings up consul
  * racing against the `systemctl daemon-reload` and subsequent `systemctl start consul` that `switch-configuration` does

I haven't been able to reproduce the probelm if my timer uses `OnUnitInactiveSec=` instead, e.g. to `3s`. This is probably because in contrast to the other two options above, this one will actually wait the given amount of time after `cdn-rsync.service` gets pulled down by the stop of consul, and waiting 3 seconds is enough for nixops to finish the deploy in that case.

Still racy, but an apparent workaround in my situation.

It is still unclear whether this also explains the same issue on the other machine (likely not), and if #33172 has some similar situation.
