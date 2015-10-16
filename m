From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: optimus -b primus
Date: Fri, 16 Oct 2015 16:04:32 +0000
Message-ID: <10282.c148755845@nixpkgs.nixlore.dev>
In-Reply-To: <10282@nixpkgs.nixlore.dev>
References: <10282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10282#issuecomment-148755845
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick look showed that we would likely need to patch `bumblebee` to not override `primus`'s library paths, otherwise this happens with a trivial fix:

```
[ 8494.297827] [DEBUG]Reading file: /nix/store/5l4scnb9b5klbvbx8qkbkyz4ivx5c68p-bumblebee-3.2.1/etc/bumblebee/bumblebee.conf
[ 8494.297943] [INFO]Configured driver: nvidia
[ 8494.298024] [DEBUG]optirun version 3.2.1 starting...
[ 8494.298035] [DEBUG]Active configuration:
[ 8494.298039] [DEBUG] bumblebeed config file: /nix/store/5l4scnb9b5klbvbx8qkbkyz4ivx5c68p-bumblebee-3.2.1/etc/bumblebee/bumblebee.conf
[ 8494.298046] [DEBUG] X display: :8
[ 8494.298051] [DEBUG] LD_LIBRARY_PATH: /nix/store/4cczdb45zcva10maxsfxz2nf5f7c456g-bumblebee-env/lib:/nix/store/dgd8k0gq45z8frr99d18xrk7yb8aaxil-bumblebee-x64-env/lib:/nix/store/bjzf91xy3hrgn94zmvxm2ljymrcxrfwh-bumblebee-i686-env/lib
[ 8494.298056] [DEBUG] Socket path: /var/run/bumblebee.socket
[ 8494.298062] [DEBUG] Accel/display bridge: primus
[ 8494.298067] [DEBUG] VGL Compression: proxy
[ 8494.298073] [DEBUG] VGLrun extra options: 
[ 8494.298078] [DEBUG] Primus LD Path: /nix/store/cwfify7zz0kzaq7kzqrcg52j7fgq8znj-primus-lib-20150428/lib:/nix/store/k7dnl6zlr0859qri17qxasq9r5dn8m9w-primus-lib-20150428/lib
[ 8494.570465] [INFO]Response: Yes. X is active.

[ 8494.570480] [INFO]Running application using primus.
[ 8494.570555] [DEBUG]Process glxgears started, PID 19197.
primus: fatal: failed to load any of the libraries: /usr/$LIB/libGL.so.1:/usr/lib/$LIB/libGL.so.1:/usr/$LIB/mesa/libGL.so.1:/usr/lib/$LIB/mesa/libGL.so.1
/usr/$LIB/libGL.so.1: cannot open shared object file: No such file or directory
/usr/lib/$LIB/libGL.so.1: cannot open shared object file: No such file or directory
/usr/$LIB/mesa/libGL.so.1: cannot open shared object file: No such file or directory
/usr/lib/$LIB/mesa/libGL.so.1: cannot open shared object file: No such file or directory
[ 8494.580299] [DEBUG]SIGCHILD received, but wait failed with No child processes
[ 8494.580314] [DEBUG]Socket closed.
[ 8494.580325] [DEBUG]Killing all remaining processes.
```

I don't have time to look further into this now, but this should be more or less trivial patch.
