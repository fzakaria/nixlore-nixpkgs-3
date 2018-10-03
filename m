From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update macOS frameworks to 10.12
Date: Wed, 03 Oct 2018 18:28:10 +0000
Message-ID: <47678.rc222418340@nixpkgs.nixlore.dev>
In-Reply-To: <47678.rc222088088@nixpkgs.nixlore.dev>
References: <47678@nixpkgs.nixlore.dev> <47678.rc222088088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47678#discussion_r222418340
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/system_kernel_symbols b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/system_kernel_symbols
> @@ -790,6 +790,8 @@ _removexattr
>  _rename
>  _rename_ext
>  _renameat
> +_renamex_np
> +_renameatx_np

I was working on automating the generation of those symbol lists as a step towards #23432
https://github.com/veprbl/libsystem_symbol_list/branches <- tool to collect lists
https://github.com/veprbl/nixpkgs/commits/libsystem_symbols <- branch intended for the PR, includes the lists and scripts to take intersection
I was never able to dedicate CPU time to bootstrap this before making a PR, but if someone would be interested in picking this up, feel free :)
