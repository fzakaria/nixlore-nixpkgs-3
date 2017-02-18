From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-container tool is broken if $NIXOS_CONFIG environment variable is set
Date: Sat, 18 Feb 2017 18:22:22 +0000
Message-ID: <22948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22948
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to create and run a container on nixos 17.03pre100896 (4450327). Unfortunately, this won't work:

~~~
# nixos-container create foo 
host IP is 10.233.1.1, container IP is 10.233.1.2

# nixos-container start foo 
Job for container@foo.service failed because a timeout was exceeded.
See "systemctl status container@foo.service" and "journalctl -xe" for details.
/run/current-system/sw/bin/nixos-container: failed to start container
~~~~

The relevant bit of the journal seems to be:

~~~
[...]
Feb 18 19:09:24 container foo[5465]:          Starting Networking Setup...
Feb 18 19:09:24 container foo[5465]: [  OK  ] Started Networking Setup.
Feb 18 19:10:54 systemd[1]: container@foo.service: Start operation timed out. Terminating.
Feb 18 19:10:54 container foo[5465]: [185B blob data]
Feb 18 19:10:54 container foo[5465]: [ TIME ] Timed out waiting for device dev-disk-by\x2dlabel-boot.device.
Feb 18 19:10:54 container foo[5465]: [DEPEND] Dependency failed for /boot.
Feb 18 19:10:54 container foo[5465]: [DEPEND] Dependency failed for Local File Systems.
Feb 18 19:10:54 container foo[5465]: [ TIME ] Timed out waiting for device sys-subsystem-net-devices-wlp2s0.device.
[...]
~~~

Apparently, the container cannot find it's boot device.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22948
