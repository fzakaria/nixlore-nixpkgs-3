From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LightDM logs to /var/log rather than journal
Date: Mon, 29 May 2017 12:43:59 +0000
Message-ID: <26172.c304652661@nixpkgs.nixlore.dev>
In-Reply-To: <26172@nixpkgs.nixlore.dev>
References: <26172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26172#issuecomment-304652661
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a `--debug` flag for lightdm which if I'm reading correctly duplicates all log messages on stderr, with that passed in I get:

```
$ journalctl -u display-manager
May 29 13:27:59 laptop display-manager[1171]: [+0.00s] DEBUG: Logging to /var/log/lightdm.log
May 29 13:27:59 laptop display-manager[1171]: [+0.00s] DEBUG: Starting Light Display Manager 1.22.0, UID=0 PID=1171
May 29 13:27:59 laptop display-manager[1171]: [+0.00s] DEBUG: Loading configuration dirs from /usr/share/lightdm/lightd
May 29 13:27:59 laptop display-manager[1171]: [+0.00s] DEBUG: Loading configuration dirs from /usr/local/share/lightdm/
May 29 13:27:59 laptop display-manager[1171]: [+0.00s] DEBUG: Loading configuration dirs from /etc/xdg/lightdm/lightdm.
May 29 13:27:59 laptop display-manager[1171]: [+0.00s] DEBUG: Loading configuration from /etc/lightdm/lightdm.conf
May 29 13:27:59 laptop display-manager[1171]: [+0.00s] DEBUG: Registered seat module local
May 29 13:27:59 laptop display-manager[1171]: [+0.00s] DEBUG: Registered seat module xremote
May 29 13:27:59 laptop display-manager[1171]: [+0.00s] DEBUG: Registered seat module unity
May 29 13:27:59 laptop display-manager[1171]: [+0.00s] DEBUG: Using D-Bus name org.freedesktop.DisplayManager
May 29 13:27:59 laptop display-manager[1171]: [+0.01s] DEBUG: Monitoring logind for seats
May 29 13:27:59 laptop display-manager[1171]: [+0.01s] DEBUG: New seat added from logind: seat0
May 29 13:27:59 laptop display-manager[1171]: [+0.01s] DEBUG: Seat seat0: Loading properties from config section Seat:*
May 29 13:27:59 laptop display-manager[1171]: [+0.01s] DEBUG: Seat seat0: Starting
May 29 13:27:59 laptop display-manager[1171]: [+0.01s] DEBUG: Seat seat0: Creating greeter session
May 29 13:27:59 laptop display-manager[1171]: [+0.01s] DEBUG: Seat seat0: Creating display server of type x
May 29 13:27:59 laptop display-manager[1171]: [+0.01s] DEBUG: Could not run plymouth --ping: Failed to execute child pr
May 29 13:27:59 laptop display-manager[1171]: [+0.01s] DEBUG: Using VT 7
May 29 13:27:59 laptop display-manager[1171]: [+0.01s] DEBUG: Seat seat0: Starting local X display on VT 7
May 29 13:27:59 laptop display-manager[1171]: [+0.01s] DEBUG: XServer 0: Logging to /var/log/x-0.log
May 29 13:27:59 laptop display-manager[1171]: [+0.01s] DEBUG: XServer 0: Writing X server authority to /run/root/:0
May 29 13:27:59 laptop display-manager[1171]: [+0.01s] DEBUG: XServer 0: Launching X Server
May 29 13:27:59 laptop display-manager[1171]: [+0.01s] DEBUG: Launching process 1179: /nix/store/f5pmddlpdya382wr3pfafd
May 29 13:27:59 laptop display-manager[1171]: [+0.01s] DEBUG: XServer 0: Waiting for ready signal from X server :0
May 29 13:27:59 laptop display-manager[1171]: [+0.01s] DEBUG: Acquired bus name org.freedesktop.DisplayManager
May 29 13:27:59 laptop display-manager[1171]: [+0.01s] DEBUG: Registering seat with bus path /org/freedesktop/DisplayMa
May 29 13:27:59 laptop display-manager[1171]: [+0.09s] DEBUG: Loading users from org.freedesktop.Accounts
May 29 13:27:59 laptop display-manager[1171]: [+0.10s] DEBUG: User /org/freedesktop/Accounts/User1000 added
May 29 13:27:59 laptop display-manager[1171]: [+0.10s] WARNING: Could not delete unused user data directory /var/lib/li
May 29 13:27:59 laptop display-manager[1171]: [+0.10s] WARNING: Could not delete unused user data directory /var/lib/li
May 29 13:27:59 laptop display-manager[1171]: [+0.11s] WARNING: Could not delete unused user data directory /var/lib/li
May 29 13:27:59 laptop display-manager[1171]: [+0.11s] WARNING: Could not delete unused user data directory /var/lib/li
May 29 13:27:59 laptop display-manager[1171]: [+0.11s] WARNING: Could not delete unused user data directory /var/lib/li
May 29 13:27:59 laptop display-manager[1171]: [+0.11s] WARNING: Could not delete unused user data directory /var/lib/li
May 29 13:27:59 laptop display-manager[1171]: [+0.11s] WARNING: Could not delete unused user data directory /var/lib/li
May 29 13:27:59 laptop display-manager[1171]: [+0.58s] DEBUG: Got signal 10 from process 1179
May 29 13:27:59 laptop display-manager[1171]: [+0.58s] DEBUG: XServer 0: Got signal from X server :0
May 29 13:27:59 laptop display-manager[1171]: [+0.58s] DEBUG: XServer 0: Connecting to XServer :0
May 29 13:27:59 laptop display-manager[1171]: [+0.58s] CRITICAL: g_object_unref: assertion 'G_IS_OBJECT (object)' faile
May 29 13:27:59 laptop display-manager[1171]: [+0.58s] DEBUG: Seat seat0: Display server ready, starting session authen
May 29 13:27:59 laptop display-manager[1171]: [+0.58s] DEBUG: Session pid=1397: Started with service 'lightdm-greeter',
May 29 13:27:59 laptop display-manager[1171]: [+0.60s] DEBUG: Session pid=1397: Authentication complete with return val
May 29 13:27:59 laptop display-manager[1171]: [+0.60s] DEBUG: Seat seat0: Session authenticated, running command
May 29 13:27:59 laptop display-manager[1171]: [+0.60s] DEBUG: Session pid=1397: Running command /nix/store/li3kfdv3yfsp
May 29 13:27:59 laptop display-manager[1171]: [+0.60s] DEBUG: Creating shared data directory /var/lib/lightdm-data/ligh
May 29 13:27:59 laptop display-manager[1171]: [+0.60s] DEBUG: Session pid=1397: Logging to /var/log/seat0-greeter.log
May 29 13:27:59 laptop lightdm[1397]: pam_unix(lightdm-greeter:session): session opened for user lightdm by (uid=0)
May 29 13:28:00 laptop display-manager[1171]: [+0.91s] DEBUG: Activating VT 7
May 29 13:28:00 laptop display-manager[1171]: [+0.91s] DEBUG: Activating login1 session c1
May 29 13:28:00 laptop display-manager[1171]: [+1.08s] DEBUG: Greeter connected version=1.22.0 api=1 resettable=false
May 29 13:28:01 laptop display-manager[1171]: [+1.87s] DEBUG: Greeter start authentication for pbogdan
May 29 13:28:01 laptop display-manager[1171]: [+1.87s] DEBUG: Session pid=1621: Started with service 'lightdm', usernam
May 29 13:28:01 laptop display-manager[1171]: [+1.88s] DEBUG: Session pid=1621: Got 1 message(s) from PAM
May 29 13:28:01 laptop display-manager[1171]: [+1.88s] DEBUG: Prompt greeter with 1 message(s)
May 29 13:28:02 laptop display-manager[1171]: [+3.42s] DEBUG: Continue authentication
May 29 13:28:02 laptop display-manager[1171]: [+3.44s] DEBUG: Session pid=1621: Authentication complete with return val
May 29 13:28:02 laptop display-manager[1171]: [+3.44s] DEBUG: Authenticate result for user pbogdan: Success
May 29 13:28:02 laptop display-manager[1171]: [+3.44s] DEBUG: User pbogdan authorized
May 29 13:28:02 laptop display-manager[1171]: [+3.46s] DEBUG: Greeter sets language en_GB.utf8
May 29 13:28:02 laptop display-manager[1171]: [+3.56s] DEBUG: Greeter requests session none+xmonad
May 29 13:28:02 laptop display-manager[1171]: [+3.56s] DEBUG: Seat seat0: Stopping greeter; display server will be re-u
May 29 13:28:02 laptop display-manager[1171]: [+3.56s] DEBUG: Terminating login1 session c1
May 29 13:28:02 laptop display-manager[1171]: [+3.56s] DEBUG: Session pid=1397: Sending SIGTERM
May 29 13:28:02 laptop display-manager[1171]: [+3.58s] DEBUG: Greeter closed communication channel
May 29 13:28:02 laptop display-manager[1171]: [+3.58s] DEBUG: Session pid=1397: Exited with return value 0
May 29 13:28:02 laptop display-manager[1171]: [+3.58s] DEBUG: Seat seat0: Session stopped
May 29 13:28:02 laptop display-manager[1171]: [+3.58s] DEBUG: Seat seat0: Greeter stopped, running session
May 29 13:28:02 laptop display-manager[1171]: [+3.58s] DEBUG: Registering session with bus path /org/freedesktop/Displa
May 29 13:28:02 laptop display-manager[1171]: [+3.58s] CRITICAL: g_object_unref: assertion 'G_IS_OBJECT (object)' faile
May 29 13:28:02 laptop display-manager[1171]: [+3.58s] DEBUG: Session pid=1621: Running command /nix/store/bywkls5bii13
May 29 13:28:02 laptop display-manager[1171]: [+3.58s] DEBUG: Creating shared data directory /var/lib/lightdm-data/pbog
May 29 13:28:02 laptop display-manager[1171]: [+3.58s] DEBUG: Session pid=1621: Logging to .xsession-errors
May 29 13:28:02 laptop lightdm[1621]: pam_unix(lightdm:session): session opened for user pbogdan by (uid=0)
May 29 13:28:04 laptop display-manager[1171]: [+5.38s] DEBUG: Activating VT 7
May 29 13:28:04 laptop display-manager[1171]: [+5.38s] DEBUG: Activating login1 session 2
```

I don't however see what can be done about the output of the X server :-(.
