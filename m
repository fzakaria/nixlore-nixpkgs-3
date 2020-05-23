From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: Interactions of `restartIfChanged, reloadIfChanged, stopIfChanged` is fragile
Date: Sat, 23 May 2020 17:10:01 +0000
Message-ID: <49528.c633097264@nixpkgs.nixlore.dev>
In-Reply-To: <49528@nixpkgs.nixlore.dev>
References: <49528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49528#issuecomment-633097264
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, to be a bit more specific here, the idea is to do the following:

 - **If any parameter in the systemd service file changed, restart the service** (via `systemctl restart` or `systemctl start|stop`, depending on `stopIfChanged`). (ignore the `X-Re*IfChanged` parameters while comparing old and new unit file)
   - Changes of the underlying binary, change of sandboxing or other systemd options should basically always restart the service, as there's no way to apply these to an already running process. We currently just never restart services with `reloadIfChanged`, which is a serious bug IMHO.
   - Provide some circuit breaker (`neverRestartIfChanged`)  for *critical* services, that shouldn't be automatically restarted (think of `display-manager.service`). We should still complain during activation to tell the user what services were skipped, so they can restart them at their convenience.

Then, we could sketch a safer reloading mechanism:

Services that provide a way to reload their configuration while running, and that want to provide the reload possibility need to indirect their configuration file via `environment.etc` (so the `ExecStart*=` parameters don't change if only the configuration file is updated)

**During activation of the new configuration, the activation script will notice only the monitored config files changed, and trigger a reload.**

I think these semantics make reloading services much safer and more predictable.
