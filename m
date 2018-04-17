From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introducing NetBSD userland
Date: Tue, 17 Apr 2018 15:27:39 +0000
Message-ID: <38822.rc182115495@nixpkgs.nixlore.dev>
In-Reply-To: <38822.rc182114407@nixpkgs.nixlore.dev>
References: <38822@nixpkgs.nixlore.dev> <38822.rc182114407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38822#discussion_r182115495
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
> @@ -0,0 +1,368 @@
> [...]
> +    SHLINKDIR="/usr/libexec";
> +    SHLIBDIR="/usr/lib";
> +
> +    # not using bsd binutils
> +    OBJCOPY = "echo fake objcopy";
> +
> +    # these values should be correct
> +    # logic needs to change for cross compile

Well these are used as the "target" by NetBSD (HOST_MACHINE_* should be set here but there are makefile issues)
