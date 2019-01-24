From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restarting containers is broken
Date: Thu, 24 Jan 2019 18:01:29 +0000
Message-ID: <43652.c457295548@nixpkgs.nixlore.dev>
In-Reply-To: <43652@nixpkgs.nixlore.dev>
References: <43652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43652#issuecomment-457295548
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing this with NixOps created containers.  `journalctl` reports:

```
-- Unit container@eic.service has begun starting up.
Jan 24 10:58:36 elphaba systemd[1]: Requested transaction contradicts existing jobs: Transaction is destructive.
Jan 24 10:58:36 elphaba systemd-machined[1089]: Failed to stop machine scope: Transaction is destructive.
Jan 24 10:58:36 elphaba container eic[27807]: Spawning container eic on /var/lib/containers/eic.
Jan 24 10:58:36 elphaba container eic[27807]: Press ^] three times within 1s to kill container.
Jan 24 10:58:36 elphaba container eic[27807]: /etc/localtime does not point into /usr/share/zoneinfo/, not updating co>
Jan 24 10:58:36 elphaba container eic[27807]: Failed to register machine: Machine 'eic' already exists
Jan 24 10:58:36 elphaba systemd[1]: container@eic.service: Main process exited, code=exited, status=1/FAILURE
Jan 24 10:58:36 elphaba systemd[1]: container@eic.service: Failed with result 'exit-code'.
Jan 24 10:58:36 elphaba systemd[1]: Failed to start Container 'eic'.
-- Subject: Unit container@eic.service has failed
```

I'm running the latest build of NixOS 18.09.
