From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative containers broken since systemd-219
Date: Wed, 02 Dec 2015 22:35:01 +0000
Message-ID: <11408.c161455535@nixpkgs.nixlore.dev>
In-Reply-To: <11408@nixpkgs.nixlore.dev>
References: <11408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11408#issuecomment-161455535
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the output of `journalctl -xe`:

```
Dec 02 16:21:05 mugen systemd[1]: Starting Container 'quassel'...
Dec 02 16:21:05 mugen container quassel[16088]: Spawning container quassel on /var/lib/containers/quassel.
Dec 02 16:21:05 mugen container quassel[16088]: Press ^] three times within 1s to kill container.
Dec 02 16:21:05 mugen container quassel[16088]: /etc/localtime does not point into /usr/share/zoneinfo/, not updating container timezone.
Dec 02 16:21:05 mugen container quassel[16088]: Failed to create mount point /var/lib/containers/quassel/var/lib/private/host-notify: No such device or address
Dec 02 16:21:05 mugen systemd[1]: container@quassel.service: Main process exited, code=exited, status=1/FAILURE
Dec 02 16:21:05 mugen container quassel[16106]: cat: /run/containers/quassel.pid: No such file or directory
Dec 02 16:21:05 mugen systemd[1]: container@quassel.service: Control process exited, code=exited status=1
Dec 02 16:21:05 mugen systemd[1]: Failed to start Container 'quassel'.
Dec 02 16:21:05 mugen systemd[1]: container@quassel.service: Unit entered failed state.
Dec 02 16:21:05 mugen systemd[1]: container@quassel.service: Failed with result 'exit-code'.
Dec 02 16:21:05 mugen systemd[1]: container@quassel.service: Service hold-off time over, scheduling restart.
Dec 02 16:21:05 mugen systemd[1]: Stopped Container 'quassel'.
```

The only thing that looks like a failure is

```
Failed to create mount point /var/lib/containers/quassel/var/lib/private/host-notify: No such device or address
```

Oh, if I delete that file, it starts!

OK, so why do I have to manually intervene here? Why does that error message bear so little resemblance to the solution? Why did this work before systemd-219?
