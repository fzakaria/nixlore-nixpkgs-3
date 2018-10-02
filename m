From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update macOS frameworks to 10.12
Date: Tue, 02 Oct 2018 20:01:47 +0000
Message-ID: <47678.rc222092250@nixpkgs.nixlore.dev>
In-Reply-To: <47678.rc222088088@nixpkgs.nixlore.dev>
References: <47678@nixpkgs.nixlore.dev> <47678.rc222088088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47678#discussion_r222092250
X-GitHub-Login: matthewbauer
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

It looks like they were introduced in xnu-3789.70.16 which corresponds to 10.12. gnulib uses it since this commit:

https://github.com/coreutils/gnulib/commit/9abc08406d458ce18eb98a286aaae618a33dd231

and from updating to latest xnu:

https://github.com/apple/darwin-xnu/blob/0a798f6738bc1db01281fc08ae024145e84df927/bsd/sys/stdio.h#L47-L48

Here is the file that defines it in XNU:

http://newosxbook.com/src.jl?tree=xnu-3789.70.16&file=/libsyscall/wrappers/renamex.c

I wonder what people think about breaking support for 10.10 and 10.11? How common are they in the wild?
