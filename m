From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] safety: init at 1.8.5
Date: Fri, 24 Jan 2020 00:22:14 +0000
Message-ID: <78258.rc370423044@nixpkgs.nixlore.dev>
In-Reply-To: <78258.patch.9c7b545b27c3@nixpkgs.nixlore.dev>
References: <78258@nixpkgs.nixlore.dev> <78258.patch.9c7b545b27c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78258#discussion_r370423044
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/safety/default.nix b/pkgs/tools/security/safety/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, python3Packages }:

generally the interpreter is what you want to import, in case you need to freeze some dependency version, this is done at the interpreter level.
```suggestion
{ stdenv, python3 }:
```
