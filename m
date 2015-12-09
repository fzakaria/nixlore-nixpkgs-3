From: "Szczyp" <Szczyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bumblebee starts xorg with log file in nix store
Date: Wed, 09 Dec 2015 04:42:28 +0000
Message-ID: <11530.c163107480@nixpkgs.nixlore.dev>
In-Reply-To: <11530@nixpkgs.nixlore.dev>
References: <11530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11530#issuecomment-163107480
X-GitHub-Login: Szczyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what i get after building from master (which is basically the same):

```
[20006.484902] [DEBUG]Found card: 01:00.0 (discrete)
[20006.484928] [DEBUG]Found card: 00:02.0 (integrated)
[20006.484936] [DEBUG]Reading file: /nix/store/9c8s0lkjh4yfhbl0qi84z5wkx8855rbv-bumblebee-3.2.1/etc/bumblebee/bumblebee.conf
[20006.485330] [DEBUG]Process modprobe started, PID 22525.
[20006.485365] [DEBUG]Hiding stderr for execution of modprobe
[20006.589432] [DEBUG]SIGCHILD received, but wait failed with No child processes
[20006.589564] [DEBUG]Process modprobe started, PID 22526.
[20006.589605] [DEBUG]Hiding stderr for execution of modprobe
[20006.644769] [DEBUG]SIGCHILD received, but wait failed with No child processes
[20006.644810] [DEBUG]Detected nouveau driver
[20006.644874] [DEBUG]bbswitch has been detected.
[20006.644887] [INFO]Switching method 'bbswitch' is available and will be used.
[20006.644900] [DEBUG]Active configuration:
[20006.644912] [DEBUG] bumblebeed config file: /nix/store/9c8s0lkjh4yfhbl0qi84z5wkx8855rbv-bumblebee-3.2.1/etc/bumblebee/bumblebee.conf
[20006.644923] [DEBUG] X display: :8
[20006.644934] [DEBUG] LD_LIBRARY_PATH:
[20006.644945] [DEBUG] Socket path: /var/run/bumblebee.socket
[20006.644955] [DEBUG] pidfile: /var/run/bumblebeed.pid
[20006.644966] [DEBUG] xorg.conf file: /nix/store/9c8s0lkjh4yfhbl0qi84z5wkx8855rbv-bumblebee-3.2.1/etc/bumblebee/xorg.conf.nouveau
[20006.644977] [DEBUG] xorg.conf.d dir: /nix/store/9c8s0lkjh4yfhbl0qi84z5wkx8855rbv-bumblebee-3.2.1/etc/bumblebee/xorg.conf.d
[20006.644989] [DEBUG] ModulePath:
[20006.644999] [DEBUG] GID name: wheel
[20006.645019] [DEBUG] Power method: auto
[20006.645030] [DEBUG] Stop X on exit: 1
[20006.645040] [DEBUG] Driver: nouveau
[20006.645051] [DEBUG] Driver module: nouveau
[20006.645061] [DEBUG] Card shutdown state: 1
[20006.645155] [DEBUG]Process modprobe started, PID 22527.
[20006.645204] [DEBUG]Hiding stderr for execution of modprobe
[20006.646217] [DEBUG]SIGCHILD received, but wait failed with No child processes
[20006.646244] [DEBUG]Configuration test passed.
[20006.646436] [INFO]/home/user1/.nix-profile/bin/bumblebeed 3.2.1 started
[20006.646593] [INFO]Switching dedicated card OFF [bbswitch]
[20006.657838] [INFO]Initialization completed - now handling client requests
[20020.154310] [DEBUG]Accepted new connection
[20020.154518] [INFO]Switching dedicated card ON [bbswitch]
[20020.566545] [INFO]Loading driver nouveau (module nouveau)
[20020.566648] [DEBUG]Process modprobe started, PID 22590.
[20021.170827] [DEBUG]Process with PID 22590 returned code 0
[20021.170912] [INFO]Starting X server on display :8.
[20021.170980] [DEBUG]Process Xorg started, PID 22606.
[20021.228051] [DEBUG]Process with PID 22606 returned code 1
[20021.228082] [ERROR][XORG] (EE)
[20021.228098] [DEBUG][XORG] Fatal server error:
[20021.228102] [ERROR][XORG] (EE) Cannot open log file "/nix/store/qx3axwkxlfqcmnykbniqdp1krr5w5xiz-xorg-server-1.17.4/var/log/Xorg.8.log"
[20021.228105] [ERROR][XORG] (EE)
[20021.228107] [ERROR][XORG] (EE)
[20021.228108] [DEBUG][XORG] Please consult the The X.Org Foundation support
[20021.228110] [DEBUG][XORG]     at http://wiki.x.org
[20021.228112] [DEBUG][XORG]  for help.
[20021.228114] [ERROR][XORG] (EE)
[20021.228116] [ERROR]X did not start properly
[20021.228177] [DEBUG]Socket closed.
```
