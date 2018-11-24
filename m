From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slang: respect TERMINFO_DIRS and ignore FHS paths
Date: Sat, 24 Nov 2018 11:15:12 +0000
Message-ID: <50976.rc236039364@nixpkgs.nixlore.dev>
In-Reply-To: <50976.rc236038896@nixpkgs.nixlore.dev>
References: <50976@nixpkgs.nixlore.dev> <50976.rc236038896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50976#discussion_r236039364
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/slang/terminfo-dirs.patch b/pkgs/development/libraries/slang/terminfo-dirs.patch
> @@ -0,0 +1,43 @@
> [...]
> + 	Terminfo_Dirs [1] = home_ti;
> +      }
> + 
> ++   if (NULL != (env = _pSLsecure_getenv ("TERMINFO_DIRS"))) {
> ++     void * tidirs_env = strdup(env);
> ++     tidir = strtok(tidirs_env, ":");
> ++     do {
> ++       if (sizeof (file) > strlen (tidir) + 5 + strlen (term))

In the original source, `file` is declared as `char file[1024];`. `sizeof file` is thus the amount of space available at file, so this is correct — the condition is "do we have enough space at `file` to store the full path to the terminfo file". C sucks. :p
