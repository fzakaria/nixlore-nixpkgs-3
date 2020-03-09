From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] FreeBSD packages: Init at 13.1
Date: Mon, 09 Mar 2020 07:20:19 +0000
Message-ID: <82131.rc389493693@nixpkgs.nixlore.dev>
In-Reply-To: <82131.patch.66aa02f190d1@nixpkgs.nixlore.dev>
References: <82131@nixpkgs.nixlore.dev> <82131.patch.66aa02f190d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82131#discussion_r389493693
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -228,11 +228,26 @@ rec {
> [...]
> +  x86_64-freebsd = {
> +    config = "x86_64-unknown-freebsd";
> +    libc = "freebsd";
> +    useLLVM = true;
> +  };
> +
> +  # Deprecate
> +  amd66-netbsd = x86_64-netbsd;

Should this be `amd64-netbsd`?
