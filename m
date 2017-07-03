From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noice: init at 0.6
Date: Mon, 03 Jul 2017 18:28:15 +0000
Message-ID: <27091.rc125340665@nixpkgs.nixlore.dev>
In-Reply-To: <27091.rc125326388@nixpkgs.nixlore.dev>
References: <27091@nixpkgs.nixlore.dev> <27091.rc125326388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27091#discussion_r125340665
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/noice/default.nix b/pkgs/applications/misc/noice/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchgit {
> +    url = "git://git.2f30.org/noice.git";
> +    rev = "refs/tags/v${version}";
> +    sha256 = "03rwglcy47fh6rb630vws10m95bxpcfv47nxrlws2li2ljam8prw";
> +  };
> +
> +  configFile = optionalString (conf!=null) (builtins.toFile "config.def.h" conf);
> +  preBuild = optionalString (conf!=null) "cp ${configFile} config.def.h";

What about something like
```nix
optionalString (conf != null) ''echo "${conf}" > config.h''
```
I suppose a heredoc would also work, in cases where `echo` wouldn't. Anyway, if you prefer an intermediate, that's fine.
