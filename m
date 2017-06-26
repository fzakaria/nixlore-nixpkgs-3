From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xen_4_8: init at 4.8.1
Date: Mon, 26 Jun 2017 21:15:24 +0000
Message-ID: <26492.rc124124133@nixpkgs.nixlore.dev>
In-Reply-To: <26492.rc121267152@nixpkgs.nixlore.dev>
References: <26492@nixpkgs.nixlore.dev> <26492.rc121267152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26492#discussion_r124124133
X-GitHub-Login: 0xABAB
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

The sleep 10 is fragile, as pointed out by others. If it cannot be done in any other way, leave it like this, but if it can be fixed, fix it. What happened to the bug report to Xen?
