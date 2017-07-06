From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: init at jul17a
Date: Thu, 06 Jul 2017 07:40:38 +0000
Message-ID: <27138.rc125830201@nixpkgs.nixlore.dev>
In-Reply-To: <27138.patch.97fb842629c8@nixpkgs.nixlore.dev>
References: <27138@nixpkgs.nixlore.dev> <27138.patch.97fb842629c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27138#discussion_r125830201
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/gildas/format-security.patch b/pkgs/applications/science/astronomy/gildas/format-security.patch
> @@ -0,0 +1,32 @@
> [...]
> +     sprintf( exec_argv[i++], "-x");
> +-    sprintf( exec_argv[i++], gdb_cmd_file);
> +-    sprintf( exec_argv[i++], app_name);
> ++    sprintf( exec_argv[i++], "%s", gdb_cmd_file);
> ++    sprintf( exec_argv[i++], "%s", app_name);
> +     exec_argv[i++] = NULL;
> +     if (i >= MAX_ARGC) {
> +         gcore_c_message(seve_e, "SIC", "Too much arguments, exiting");

much -> many

Also please output how many arguments were given and how many was the maximum expected.
