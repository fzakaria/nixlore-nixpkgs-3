From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nginx is restarted instead of reloaded on configuration changes
Date: Fri, 03 Jun 2016 17:43:08 +0000
Message-ID: <15906.c223645164@nixpkgs.nixlore.dev>
In-Reply-To: <15906@nixpkgs.nixlore.dev>
References: <15906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15906#issuecomment-223645164
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, you're right. This is harder than I initially anticipated.

So, you'd want to run the test _after_ the `activationScripts`, but _before_ stopping the service. Whereas in some cases you need to stop the service _before_ `activationScripts`, because otherwise the service would be running with a non-existent or incorrect user. It seems to be fully correct you'd want some kind of dependency system for the activation scripts, but even then I'm not sure all cases are covered.

A different approach would be to automatically `nixos-rebuild --rollback` when an `activationScript` has failed. The service is still stopped and started, so connections will be dropped. However, it can be mitigated a bit using a systemd-socket.

A systemd-socket by itself wouldn't be that bad of an idea to have as an NixOS option.

With automatic rollback it would even be unnecessary to use `nginx -t`, as a service that cannot be started will also automatically rollback the configuration switch.

Does this seem like a sane feature to add to `nixos-rebuild` or `switch-to-configuration.pl`?
