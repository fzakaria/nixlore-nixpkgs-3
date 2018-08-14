From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-ga: fix working guest-shutdown
Date: Tue, 14 Aug 2018 18:18:52 +0000
Message-ID: <44836.rc210053970@nixpkgs.nixlore.dev>
In-Reply-To: <44836.patch.4e8e95fabf49@nixpkgs.nixlore.dev>
References: <44836@nixpkgs.nixlore.dev> <44836.patch.4e8e95fabf49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44836#discussion_r210053970
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/fix-qemu-ga.patch b/pkgs/applications/virtualization/qemu/fix-qemu-ga.patch
> @@ -0,0 +1,22 @@
> [...]
> ++++ b/qga/commands-posix.c
> +@@ -102,6 +102,8 @@ void qmp_guest_shutdown(bool has_mode, const char *mode, Error **errp)
> +         reopen_fd_to_null(1);
> +         reopen_fd_to_null(2);
> +
> ++        execle("/run/current-system/sw/bin/shutdown", "shutdown", "-h", shutdown_flag, "+0",
> ++               "hypervisor initiated shutdown", (char*)NULL, environ);
> +         execle("/sbin/shutdown", "shutdown", "-h", shutdown_flag, "+0",

This assumes it is running on NixOS, why would this be the case? Packages should also be able to run on other OSes.
