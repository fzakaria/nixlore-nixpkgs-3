From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] incron: init at 0.5.12
Date: Wed, 29 Aug 2018 14:16:44 +0000
Message-ID: <45638.rc213695248@nixpkgs.nixlore.dev>
In-Reply-To: <45638.patch.64fd3f10aaac@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev> <45638.patch.64fd3f10aaac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638#discussion_r213695248
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/incron/default_path.patch b/pkgs/tools/system/incron/default_path.patch
> @@ -0,0 +1,36 @@
> [...]
> ++
> +     if (    setenv("LOGNAME",   pwd->pw_name,   1) != 0
> +         ||  setenv("USER",      pwd->pw_name,   1) != 0
> +         ||  setenv("USERNAME",  pwd->pw_name,   1) != 0
> +         ||  setenv("HOME",      pwd->pw_dir,    1) != 0
> +         ||  setenv("SHELL",     pwd->pw_shell,  1) != 0
> +-        ||  setenv("PATH",      DEFAULT_PATH,   1) != 0)
> ++        ||  setenv("PATH",      DEFAULT_PATH.c_str(),   1) != 0)

Maybe instead of the patch to add PATH entries, we should instead delete this PATH-setting code and defer to some other PATH loading mechanism. This seems hairy and prone to problems.
