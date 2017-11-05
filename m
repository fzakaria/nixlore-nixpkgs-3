From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add NIX_LD_LIBRARY_PATH
Date: Sun, 05 Nov 2017 17:50:10 +0000
Message-ID: <31263.rc148964903@nixpkgs.nixlore.dev>
In-Reply-To: <31263.rc148956133@nixpkgs.nixlore.dev>
References: <31263@nixpkgs.nixlore.dev> <31263.rc148956133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31263#discussion_r148964903
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/NIX_LD_LIBRARY_PATH.patch b/pkgs/development/libraries/glibc/NIX_LD_LIBRARY_PATH.patch
> @@ -0,0 +1,59 @@
> [...]
> ++      _dl_fatal_printf ("can't allocate combined_library_path\n");
> ++
> ++    strcpy (combined_library_path, library_path);
> ++
> ++    if (strlen (library_path) > 0)
> ++      strcat (combined_library_path, ":");
> ++
> ++    strcat (combined_library_path, nix_library_path);

I'd prefer this code to be as straightforward as possible :-)
