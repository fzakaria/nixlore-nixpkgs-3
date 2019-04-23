From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: 1.16.0 -> 1.18.0
Date: Tue, 23 Apr 2019 04:42:17 +0000
Message-ID: <60060.rc277516001@nixpkgs.nixlore.dev>
In-Reply-To: <60060.rc277510601@nixpkgs.nixlore.dev>
References: <60060@nixpkgs.nixlore.dev> <60060.rc277510601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60060#discussion_r277516001
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/fix-paths.patch b/pkgs/tools/networking/network-manager/fix-paths.patch
> @@ -63,4 +65,3 @@
>   	g_ptr_array_add (argv, "--use-blacklist");
>   	g_ptr_array_add (argv, (char *) arg1);
>   
> - 	va_start (ap, arg1);

Ah, this caught my eye too. But then I realized that this is a line removed from the existing patch, rather than a new diff within this patch dictating that `va_start ...` should be removed from the target file -- so as long as this patch applies, the patch is semantically the same as before.
