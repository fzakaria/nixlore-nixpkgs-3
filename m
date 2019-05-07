From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_5_0: restore __kernel_fpu_{begin,restore}
Date: Tue, 07 May 2019 05:55:23 +0000
Message-ID: <61076.rc281469605@nixpkgs.nixlore.dev>
In-Reply-To: <61076.patch.7b77c27caa86@nixpkgs.nixlore.dev>
References: <61076@nixpkgs.nixlore.dev> <61076.patch.7b77c27caa86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61076#discussion_r281469605
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/export_kernel_fpu_functions.patch b/pkgs/os-specific/linux/kernel/export_kernel_fpu_functions.patch
> @@ -0,0 +1,60 @@
> [...]
> + {
> + 	struct fpu *fpu = &current->thread.fpu;
> +
> +@@ -121,6 +122,7 @@ static void __kernel_fpu_end(void)
> +
> + 	kernel_fpu_enable();
> + }
> ++EXPORT_SYMBOL(__kernel_fpu_end);

The way the zfs build system works is that it just picks up the symbols if they are exported.
