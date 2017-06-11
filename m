From: "michalpalka" <michalpalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xen_4_8: init at 4.8.1
Date: Sun, 11 Jun 2017 08:25:23 +0000
Message-ID: <26492.rc121275272@nixpkgs.nixlore.dev>
In-Reply-To: <26492.rc121267152@nixpkgs.nixlore.dev>
References: <26492@nixpkgs.nixlore.dev> <26492.rc121267152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26492#discussion_r121275272
X-GitHub-Login: michalpalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/0004-fix-oxenstored-systemd-notification-race.patch b/pkgs/applications/virtualization/xen/0004-fix-oxenstored-systemd-notification-race.patch
> @@ -0,0 +1,15 @@
> [...]
> +@@ -66,6 +66,11 @@
> + 
> + 	systemd-notify --booted 2>/dev/null || timeout_xenstore $XENSTORED || exit 1
> + 
> ++	# We wait for 10 seconds here as otherwise the sd_notify() notification
> ++	# from the oxenstored process might not be properly registered by systemd
> ++	# if this process quits before the notification is sent.
> ++	sleep 10

It is hard to pick the right value here, as the call to `sd_notify()` may be delayed by an arbitrary amount of time. Probably 1 second would be enough, but I chose 10 just to be on a safe side. Please note that this delay will not delay the boot process, as systemd will go ahead and start other units as soon as it gets the notification. So the only effect of a longer delay will be the shell script running for some time afterwards. On the other hand, if the notification is lost then the startup of the unit will hang for a longer time until it gets timed out by systemd and fails.

This is an ugly workaround–I believe that you can solve it properly by using `MAINPID=` together with `sd_notify()`. I will submit a bug report about it to xen.
