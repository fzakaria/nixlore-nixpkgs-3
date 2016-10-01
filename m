From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linenoise: init at git-2016-09-30
Date: Sat, 01 Oct 2016 07:13:14 +0000
Message-ID: <19117.rc81445441@nixpkgs.nixlore.dev>
In-Reply-To: <19117.patch.9d06c155e7df@nixpkgs.nixlore.dev>
References: <19117@nixpkgs.nixlore.dev> <19117.patch.9d06c155e7df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19117#discussion_r81445441
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/linenoise/create-pkg-config-file.sh b/pkgs/development/libraries/linenoise/create-pkg-config-file.sh
> @@ -0,0 +1,13 @@
> [...]
> +exec_prefix=\${prefix}
> +libdir=\${exec_prefix}/lib
> +includedir=\${prefix}/include
> +
> +Name: linenoise
> +Description: A minimal, zero-config, BSD licensed, readline replacement.
> +Requires:
> +Version: git-2016-09-30

Also, this is out of sync with the expression. Maybe generate this inline or use `substituteAll` to ensure consistency.
