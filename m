From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slang: respect TERMINFO_DIRS and ignore FHS paths
Date: Sat, 24 Nov 2018 10:59:04 +0000
Message-ID: <50976.rc236038896@nixpkgs.nixlore.dev>
In-Reply-To: <50976.patch.8bf5d3a34eb6@nixpkgs.nixlore.dev>
References: <50976@nixpkgs.nixlore.dev> <50976.patch.8bf5d3a34eb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50976#discussion_r236038896
X-GitHub-Login: symphorien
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

Did you mean strlen instead of sizeof  ? `sizeof file` would be the size of a pointer if I understand C correctly.
