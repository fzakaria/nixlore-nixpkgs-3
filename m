From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "update-locatedb.service: Failed at step NAMESPACE spawning"
Date: Sun, 08 Oct 2017 13:32:38 +0000
Message-ID: <15083.c335006896@nixpkgs.nixlore.dev>
In-Reply-To: <15083@nixpkgs.nixlore.dev>
References: <15083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15083#issuecomment-335006896
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and I see no "Failed at step NAMESPACE" errors in journalctl -u update-locatedb.service.

@jerith666: Be aware that if a service that prints something _immediately_ before it exits it may leave systemd/journald unable to associate those messages with the unit that produced them (a race between the process exiting and journald getting process metadata from the kernel and attaching it to the log entry). Sometimes you have to "journalctl --since=-15m | grep the-service" to see it.
