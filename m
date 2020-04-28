From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] coreutils: 8.31 -> 8.32
Date: Tue, 28 Apr 2020 22:31:15 +0000
Message-ID: <85953.rc416963090@nixpkgs.nixlore.dev>
In-Reply-To: <85953@nixpkgs.nixlore.dev>
References: <85953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85953#discussion_r416963090
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/getdents64.patch b/pkgs/tools/misc/coreutils/getdents64.patch
> @@ -0,0 +1,45 @@
> [...]
> +-#ifdef __linux__
> +       else if (! found_any_entries)
> +         {
> ++#if defined __linux__ && defined SYS_getdents64
> +           /* If readdir finds no directory entries at all, not even "." or
> +              "..", then double check that the directory exists.  */
> +-          if (syscall (SYS_getdents, dirfd (dirp), NULL, 0) == -1
> ++          if (syscall (SYS_getdents64, dirfd (dirp), NULL, 0) == -1

Perhaps we should instead fetch https://github.com/coreutils/coreutils/commit/10fcb97bd728f09d4a027eddf8ad2900f0819b0a
