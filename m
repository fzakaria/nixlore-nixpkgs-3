From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: Interactions of `restartIfChanged, reloadIfChanged, stopIfChanged` is fragile
Date: Fri, 01 May 2020 00:57:45 +0000
Message-ID: <49528.c622196884@nixpkgs.nixlore.dev>
In-Reply-To: <49528@nixpkgs.nixlore.dev>
References: <49528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49528#issuecomment-622196884
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had some discussion with @aanderse about reload behaviour and also digged into the `switch-to-configuration` script some time, so I can provide a bit more insight on the behaviour:

As for the 3 booleans, they might still be required, but maybe the names are misleading:

 - `restartIfChanged` will control whether the unit will be `systemctl restart`ed, or separately stopped, and later started during activation
 - `stopIfChanged` controls whether the unit should be stopped, if it isn't part of the next generation we're switching to, or should be left running
 - `reloadIfChanged` currently controls whether a changed unit should just be reloaded on all changes, or restarted.

Even when a unit provides a way to be reloaded, there's still cases where a restart is necessary - like when the underlying binary is exchanged due to a (security) update, or some of the other directives in the systemd unit changed (like the user a service should run as, sandboxing options etc.).

This is currently a big bug IMHO, and we should only reload when its safe, and in all other cases restart.

I'll tinker around with the semantics a bit, but my current idea could entirely deprecate the need for a `reloadIfChanged` option, while still allowing safe restarts, if only configuration has been updated.
