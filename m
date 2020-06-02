From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.physlock.lockOn.extraTargets does not lock after startup
Date: Tue, 02 Jun 2020 07:16:14 +0000
Message-ID: <33168.c637341205@nixpkgs.nixlore.dev>
In-Reply-To: <33168@nixpkgs.nixlore.dev>
References: <33168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33168#issuecomment-637341205
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> systemd[1]: Starting Physlock...
> physlock-start[774]: physlock: Unable to detect user of tty1

That's a physlock issue, it should assume "root" as a user in this case, IMHO, but that's not the problem here.

The real problem is that the example code in `nixos/modules/services/security/physlock.nix` is incorrect (I never tested it, I just produced a seeming sane example from thin air) uses `before` attribute where in this case it should be setting "ExecStartPost=systemctl start physlock" in "display-manager.service" (as per systemd.service(5)) or something, which would do what you want and the example describes.

But clearly, that is not the ideal solution either, since "ExecStartPost" is an internal thing of the "display-manager.service" and could be used by other modules. Ideally, there would be a way to define systemd service which would be run after another service when that other service starts but systemd.unit(5) seems to say this is impossible:

>> Before=, After=
>>    These two settings expect a space-separated list of unit names. They configure ordering dependencies between units. If a unit foo.service contains a setting Before=bar.service and both units are being started, bar.service's start-up is delayed until foo.service has finished starting up.

To repeat:

>> both units are being started

So, I'd say this is a bug in documentation. Let's use another example, maybe?
