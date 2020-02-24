From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: Fix abort w/NIX_DEBUG_INFO_DIRS patch
Date: Mon, 24 Feb 2020 05:03:53 +0000
Message-ID: <80929.rc383086981@nixpkgs.nixlore.dev>
In-Reply-To: <80929.patch.ba106461d59e@nixpkgs.nixlore.dev>
References: <80929@nixpkgs.nixlore.dev> <80929.patch.ba106461d59e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80929#discussion_r383086981
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gdb/debug-info-from-env.patch b/pkgs/development/tools/misc/gdb/debug-info-from-env.patch
> @@ -3,11 +3,13 @@ of directories with separate debugging information files.
> [...]
>   
>  -  debug_file_directory = relocate_gdb_directory (DEBUGDIR,
>  +  debug_file_directory = getenv("NIX_DEBUG_INFO_DIRS");
>  +
>  +  if (debug_file_directory == NULL)
>  +    debug_file_directory = relocate_gdb_directory (DEBUGDIR,
>   						 DEBUGDIR_RELOCATABLE);
> ++  else debug_file_directory = xstrdup(debug_file_directory);

Switching the order of branches (first xstrdup, then relocate) would improve readability; otherwise this LGTM. Thank you!
