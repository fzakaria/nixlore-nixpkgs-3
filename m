From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container tool is broken if $NIXOS_CONFIG environment variable is set
Date: Mon, 27 Feb 2017 20:31:01 +0000
Message-ID: <22948.c282843676@nixpkgs.nixlore.dev>
In-Reply-To: <22948@nixpkgs.nixlore.dev>
References: <22948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22948#issuecomment-282843676
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the `nofail` option and this does make a difference, indeed. I see now that system attempts to start all kinds of crazy services which *definitely* belong to the host system -- not into the container. Here's just a snippet of the output:

~~~
Feb 27 21:25:33 latitude kernel: bbswitch: discrete card already disabled
Feb 27 21:25:33 latitude container foo[9074]: [  OK  ] Started S.M.A.R.T. Daemon.
Feb 27 21:25:33 latitude container foo[9074]:          Starting Extra networking commands....
Feb 27 21:25:33 latitude container foo[9074]: [  OK  ] Started Disable NVIDIA Card.
Feb 27 21:25:33 latitude container foo[9074]: [FAILED] Failed to start Configure I/O Scheduler.
Feb 27 21:25:33 latitude container foo[9074]: See 'systemctl status set-io-scheduler.service' for details.
Feb 27 21:25:33 latitude container foo[9074]: [  OK  ] Started Extra networking commands..
Feb 27 21:25:33 latitude container foo[9074]: [  OK  ] Started Cleanup old Diffie-Hellman parameters.
Feb 27 21:25:33 latitude container foo[9074]: [  OK  ] Started Name Service Cache Daemon.
Feb 27 21:25:33 latitude container foo[9074]: [  OK  ] Reached target User and Group Name Lookups.
Feb 27 21:25:33 latitude container foo[9074]:          Starting Login Service...
Feb 27 21:25:33 latitude container foo[9074]: [  OK  ] Reached target Host and Network Name Lookups.
Feb 27 21:25:33 latitude container foo[9074]: [  OK  ] Started D-Bus System Message Bus.
Feb 27 21:25:33 latitude container foo[9074]: [  OK  ] Started Login Service.
Feb 27 21:25:33 latitude container foo[9074]:          Starting X11 Server...
Feb 27 21:25:33 latitude container foo[9074]: [  OK  ] Started X11 Server.
Feb 27 21:25:34 latitude container foo[9074]: [  OK  ] Started SSH Host Key Generation.
Feb 27 21:25:34 latitude container foo[9074]: [  OK  ] Started SSH Daemon.
Feb 27 21:25:34 latitude container foo[9074]: [  OK  ] Stopped X11 Server.
Feb 27 21:25:34 latitude container foo[9074]:          Starting X11 Server...
Feb 27 21:25:34 latitude container foo[9074]: [  OK  ] Started X11 Server.
Feb 27 21:25:36 latitude container foo[9074]: [  OK  ] Stopped X11 Server.
Feb 27 21:25:36 latitude container foo[9074]:          Starting X11 Server...
Feb 27 21:25:36 latitude container foo[9074]: [  OK  ] Started X11 Server.
Feb 27 21:25:37 latitude container foo[9074]: [  OK  ] Stopped X11 Server.
Feb 27 21:25:37 latitude container foo[9074]: [FAILED] Failed to start X11 Server.
Feb 27 21:25:37 latitude container foo[9074]: See 'systemctl status display-manager.service' for details.
[  *** ]
[    **] (2 of 3
[***   ] (1 of 3) A star
[***   ] (3 of 3) A start job is
[    **] (2 of 3) A start job is running
[  *** ] (1 of 3) A start job is running for…-
Feb 27 21:27:03 latitude systemd[1]: container@foo.service: Start operation timed out. Terminating.
[ TIME ] Timed out waiting for device dev-disk-by\x2dlabel-root.device.
~~~

Notice how the container even attempts to set up a `display-manager.service` for X11!

So clearly this container is created using the host's `configuration.nix` file, not the one from `/var/lib/containers/foo/etc/nixos/configuration.nix`, which looks genuine.
