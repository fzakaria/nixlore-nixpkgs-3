From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using ACME certificates in Nginx: "At the moment you still have to restart Nginx after the ACME certs arrive."
Date: Mon, 11 Dec 2017 19:42:45 +0000
Message-ID: <30945.c350835265@nixpkgs.nixlore.dev>
In-Reply-To: <30945@nixpkgs.nixlore.dev>
References: <30945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30945#issuecomment-350835265
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chris-martin: Yup, nginx config is generated with services.nginx.virtualHosts... and enableAcme is true for all 3 vhosts. All the acme stuff seems to be working fine and according to the logs nginx was reloaded:
```
Subject: Unit nginx.service has begun reloading its configuration
Defined-By: systemd
Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel

Unit nginx.service has begun reloading its configuration
---
Subject: Unit nginx.service has finished reloading its configuration
Defined-By: systemd
Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel

Unit nginx.service has finished reloading its configuration

The result is done.
---
Subject: Unit acme-graylog.logsrv.xyz.service has finished start-up
Defined-By: systemd
Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel

Unit acme-graylog.<removed>.xyz.service has finished starting up.

The start-up result is done.
```
(please ignore the unusual formatting as this is extracted from Graylog as the original journal entry was no longer available due to log rotation)

I can see no error/warning of any kind. Just a moment after nginx reload is completed the acme unit startup is completed so it looks ok but nginx was still using the old certificates.
According to some quick research it should be sufficient to send SIGHUP to nginx which is exactly what is done at https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/nginx/default.nix#L572 so I have no idea why it is not working.

This is the 2nd time this has happened to me. I dismissed the first one as I was unsure of the circumstances. It is quite hard to debug as one usually only notices the issue days(weeks) later when the certificate is expired.
