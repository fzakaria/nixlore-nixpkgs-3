From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Polish keyboard layout is not working under Gnome out of the blue
Date: Thu, 05 Jul 2018 11:26:19 +0000
Message-ID: <42987.c402692015@nixpkgs.nixlore.dev>
In-Reply-To: <42987@nixpkgs.nixlore.dev>
References: <42987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42987#issuecomment-402692015
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, looks like a problem with the Polish files. When I add Polish and try to view the layout in the control center, I get the following in the journal:

```
Jul 05 13:22:32 kaiser /nix/store/8kr96ljnp0b2cjfxyv3gqzahnmqads6k-gdm-3.28.2/libexec/gdm-x-session[1440]: syntax error: line 500 of pl
Jul 05 13:22:32 kaiser /nix/store/8kr96ljnp0b2cjfxyv3gqzahnmqads6k-gdm-3.28.2/libexec/gdm-x-session[1440]: The XKEYBOARD keymap compiler (xkbcomp) reports:
Jul 05 13:22:32 kaiser /nix/store/8kr96ljnp0b2cjfxyv3gqzahnmqads6k-gdm-3.28.2/libexec/gdm-x-session[1440]: > Error:            Error interpreting include file "pl"
Jul 05 13:22:32 kaiser /nix/store/8kr96ljnp0b2cjfxyv3gqzahnmqads6k-gdm-3.28.2/libexec/gdm-x-session[1440]: >                   Exiting
Jul 05 13:22:32 kaiser /nix/store/8kr96ljnp0b2cjfxyv3gqzahnmqads6k-gdm-3.28.2/libexec/gdm-x-session[1440]: >                   Abandoning symbols file "default"
Jul 05 13:22:32 kaiser /nix/store/8kr96ljnp0b2cjfxyv3gqzahnmqads6k-gdm-3.28.2/libexec/gdm-x-session[1440]: Errors from xkbcomp are not fatal to the X server
Jul 05 13:22:32 kaiser /nix/store/8kr96ljnp0b2cjfxyv3gqzahnmqads6k-gdm-3.28.2/libexec/gdm-x-session[1440]: (EE) Error loading keymap /tmp/server-0.xkm
Jul 05 13:22:32 kaiser kernel: .gkbd-keyboard-[10376]: segfault at 40 ip 00007f237e19225a sp 00007ffca57b9ea0 error 4 in libgnomekbdui.so.8.0.0[7f237e181000+16000]
Jul 05 13:22:32 kaiser systemd[1]: Started Process Core Dump (PID 10382/UID 0).
-- Subject: Unit systemd-coredump@2-10382-0.service has finished start-up
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit systemd-coredump@2-10382-0.service has finished starting up.
-- 
-- The start-up result is RESULT.
Jul 05 13:22:32 kaiser systemd-coredump[10383]: Process 10376 (.gkbd-keyboard-) of user 1000 dumped core.
-- Subject: Process 10376 (.gkbd-keyboard-) dumped core
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- Documentation: man:core(5)
-- 
-- Process 10376 (.gkbd-keyboard-) crashed and dumped core.
-- 
-- This usually indicates a programming error in the crashing program and
-- should be reported to its vendor as a bug.
```

Czech and Slovak work for me.
