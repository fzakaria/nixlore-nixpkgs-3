From: "eskimor" <eskimor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Errors with fwupd
Date: Thu, 30 Mar 2017 09:59:11 +0000
Message-ID: <24376.c290362241@nixpkgs.nixlore.dev>
In-Reply-To: <24376@nixpkgs.nixlore.dev>
References: <24376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24376#issuecomment-290362241
X-GitHub-Login: eskimor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! Although the second error messages persists and also when firing up fwupdmgr now I get:

```
fwupdmgr get-devices
^C^C^C^C^C^C^C^C^C^C^C^CError calling StartServiceByName for org.freedesktop.fwupd: GDBus.Error:org.freedesktop.DBus.Error.TimedOut: Failed to activate service 'org.freedesktop.fwupd': timed out

```

Reason being:

```
-- Unit fwupd.service has begun starting up.
Mar 30 11:25:08 xps13 systemd[9314]: fwupd.service: Failed at step NAMESPACE spawning /nix/store/5bmh4ikv3fldp069mh4p29dsplx6f1nh-fwupd-0.8.1/libexec/fwupd/fwupd: No such file or directory
-- Subject: Process /nix/store/5bmh4ikv3fldp069mh4p29dsplx6f1nh-fwupd-0.8.1/libexec/fwupd/fwupd could not be executed
-- Defined-By: systemd
-- Support: http://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- The process /nix/store/5bmh4ikv3fldp069mh4p29dsplx6f1nh-fwupd-0.8.1/libexec/fwupd/fwupd could not be executed and failed.
```

which is weird, because the file exists and works just fine when executing it by hand - but still refresh not working.
