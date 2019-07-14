From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Wrap Qt applications
Date: Sun, 14 Jul 2019 01:08:20 +0000
Message-ID: <54525.c511164934@nixpkgs.nixlore.dev>
In-Reply-To: <54525@nixpkgs.nixlore.dev>
References: <54525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54525#issuecomment-511164934
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `plasma5` nixos test is failing to start the plasma desktop with these changes. The relevant output is:

~~~
machine# [   53.670915] dbus-daemon[776]: [session uid=1000 pid=774] Activating service name='org.kde.ActivityManager' requested by ':1.12' (uid=1000 pid=900 comm="/run/current-system/sw/bin/plasmashell ")
machine# [   54.384719] org.kde.ActivityManager[776]: qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
machine# [   54.415809] org.kde.ActivityManager[776]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
~~~

Which references the `kactivitymanagerd` service. From the config file dbus launches `libexec/kactivitymanagerd`. Which, based on my reading of the wrap script contains:

~~~
    local targetDirs=( "$prefix/bin" )                                                                                               
    echo "wrapping Qt applications in ${targetDirs[@]}"                                                                              
~~~

That will not wrap `libexec` binaries. This is consistent with the observation that`kactivitymonitord` is not wrapped.

I haven't looked at anything else tho. Is the wrapper missing searching libexec? Or is there something else required for libexec executables?
