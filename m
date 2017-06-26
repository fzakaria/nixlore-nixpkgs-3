From: "michalpalka" <michalpalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xen_4_8: init at 4.8.1
Date: Mon, 26 Jun 2017 21:35:13 +0000
Message-ID: <26492.rc124128265@nixpkgs.nixlore.dev>
In-Reply-To: <26492.rc121267152@nixpkgs.nixlore.dev>
References: <26492@nixpkgs.nixlore.dev> <26492.rc121267152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26492#discussion_r124128265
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

Actually, this code has since been dropped from the PR–see comment below, which I reproduce here:

> Interestingly, as I just found out, the patch is not needed anymore as I cannot reproduce the problematic behaviour with systemd 233. It seems that there was a problem with systemd 232, which led to the notification being dropped. Given that, it seems that the scripts in xen are correct, and the patch can be dropped–I'll drop it from the commit.
