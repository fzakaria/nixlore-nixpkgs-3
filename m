From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python2Packages.supervisor: 3.1.4 -> 3.3.4
Date: Fri, 25 May 2018 21:19:12 +0000
Message-ID: <41085.rc191011809@nixpkgs.nixlore.dev>
In-Reply-To: <41085.patch.e264c3412425@nixpkgs.nixlore.dev>
References: <41085@nixpkgs.nixlore.dev> <41085.patch.e264c3412425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41085#discussion_r191011809
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supervisor/default.nix b/pkgs/development/python-modules/supervisor/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  # Supervisor requires Python 2.4 or later but does not work on any version of Python 3.  You are using version 3.6.5 (default, Mar 28 2018, 10:24:30)
> +  disabled = isPy3k;
> +
> +  meta = {
> +    description = "A system for controlling process state under UNIX";
> +    homepage = http://supervisord.org/;
> +    maintainers = with lib.maintainers; [ zimbatm ];
> +  };

```
license = lib.licenses.free; # http://www.repoze.org/LICENSE.txt
```
