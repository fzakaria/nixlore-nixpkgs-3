From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] incron: init at 0.5.12
Date: Wed, 29 Aug 2018 15:10:49 +0000
Message-ID: <45638.rc213718339@nixpkgs.nixlore.dev>
In-Reply-To: <45638.rc213695248@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev> <45638.rc213695248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638#discussion_r213718339
X-GitHub-Login: aanderse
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

@grahamc If I modified such that user incrontab files ran with config.system.path as the PATH as mentioned by @jtojnar and left the extraPackages option for the system incrontab would that be acceptable?
