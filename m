From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ensure dbus detects new services
Date: Mon, 12 Dec 2016 15:40:31 +0000
Message-ID: <20871.c266463397@nixpkgs.nixlore.dev>
In-Reply-To: <20871@nixpkgs.nixlore.dev>
References: <20871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20871#issuecomment-266463397
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@layus Tested this patch but I still get the security policy error:

```

webserver.> ● avahi-daemon.service - Avahi mDNS/DNS-SD Stack
webserver.>    Loaded: loaded (/nix/store/f9ddz8k0rfzdyv5bk6awdflpvf2kfv8w-unit-avahi-daemon.service/avahi-daemon.service; bad; vendor preset: enabled)
webserver.>    Active: failed (Result: exit-code) since Mon 2016-12-12 15:36:25 UTC; 107ms ago
webserver.>   Process: 2003 ExecStart=/nix/store/b4lr10q8v3jcr0d6gc8yfhk8r1673aa6-unit-script/bin/avahi-daemon-start (code=exited, status=255)
webserver.>   Process: 1989 ExecStartPre=/nix/store/fhspsv0alf2xkrv2799jbd5q50203nhc-unit-script/bin/avahi-daemon-pre-start (code=exited, status=0/SUCCESS)
webserver.>  Main PID: 2003 (code=exited, status=255)
webserver.>    Status: "avahi-daemon 0.6.32 exiting."
webserver.>
webserver.> Dec 12 15:36:25 webserver avahi-daemon[2003]: Found user 'avahi' (UID 10) and group 'avahi' (GID 10).
webserver.> Dec 12 15:36:25 webserver avahi-daemon[2003]: Successfully dropped root privileges.
webserver.> Dec 12 15:36:25 webserver avahi-daemon[2003]: avahi-daemon 0.6.32 starting up.
webserver.> Dec 12 15:36:25 webserver avahi-daemon[2003]: dbus_bus_request_name(): Connection ":1.14" is not allowed to own the service "org.freedesktop.Avahi" due to security policies in the configuration file
webserver.> Dec 12 15:36:25 webserver avahi-daemon[2003]: WARNING: Failed to contact D-Bus daemon.
webserver.> Dec 12 15:36:25 webserver avahi-daemon[2003]: avahi-daemon 0.6.32 exiting.
webserver.> Dec 12 15:36:25 webserver systemd[1]: avahi-daemon.service: Main process exited, code=exited, status=255/n/a
webserver.> Dec 12 15:36:25 webserver systemd[1]: Failed to start Avahi mDNS/DNS-SD Stack.
webserver.> Dec 12 15:36:25 webserver systemd[1]: avahi-daemon.service: Unit entered failed state.
webserver.> Dec 12 15:36:25 webserver systemd[1]: avahi-daemon.service: Failed with result 'exit-code'.
```
