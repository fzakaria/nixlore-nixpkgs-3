From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add NIX_LD_LIBRARY_PATH
Date: Mon, 06 Nov 2017 09:38:57 +0000
Message-ID: <31263.rc149029997@nixpkgs.nixlore.dev>
In-Reply-To: <31263.rc148956127@nixpkgs.nixlore.dev>
References: <31263@nixpkgs.nixlore.dev> <31263.rc148956127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31263#discussion_r149029997
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/NIX_LD_LIBRARY_PATH.patch b/pkgs/development/libraries/glibc/NIX_LD_LIBRARY_PATH.patch
> @@ -0,0 +1,59 @@
> [...]
> ++
> ++    if (!combined_library_path)
> ++      _dl_fatal_printf ("can't allocate combined_library_path\n");
> ++
> ++    strcpy (combined_library_path, library_path);
> ++
> ++    if (strlen (library_path) > 0)
> ++      strcat (combined_library_path, ":");

Of course but you could do `[len + 1] = '\0'`. My point is that we want to avoid as much overhead as possible because this code executes with /any/ new process in the entire OS. However I'm not adamant on those -- if others think it's negligible let's merge, I see no other problems with that.
