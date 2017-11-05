From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add NIX_LD_LIBRARY_PATH
Date: Sun, 05 Nov 2017 12:36:37 +0000
Message-ID: <31263.rc148956168@nixpkgs.nixlore.dev>
In-Reply-To: <31263.patch.f6c70d8eb24f@nixpkgs.nixlore.dev>
References: <31263@nixpkgs.nixlore.dev> <31263.patch.f6c70d8eb24f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31263#discussion_r148956168
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/NIX_LD_LIBRARY_PATH.patch b/pkgs/development/libraries/glibc/NIX_LD_LIBRARY_PATH.patch
> @@ -0,0 +1,59 @@
> [...]
> +   DL_SYSDEP_OSCHECK (_dl_fatal_printf);
> + #endif
> +
> ++  char *nix_library_path = getenv ("NIX_LD_LIBRARY_PATH");
> ++  char *combined_library_path;
> ++
> ++  if (nix_library_path) {
> ++    combined_library_path = malloc (strlen (library_path) + strlen (nix_library_path) + 2);

Compute `library_path` length once.
