From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix nix-shell command example in python docs
Date: Fri, 03 Nov 2017 17:39:50 +0000
Message-ID: <31197.rc148849222@nixpkgs.nixlore.dev>
In-Reply-To: <31197.rc148825933@nixpkgs.nixlore.dev>
References: <31197@nixpkgs.nixlore.dev> <31197.rc148825933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31197#discussion_r148849222
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.md b/doc/languages-frameworks/python.md
> @@ -165,7 +165,7 @@ run the script in the `python3` shell.
>  
>  ```py
>  #! /usr/bin/env nix-shell
> -#! nix-shell -i 'python3.withPackages(ps: [ps.numpy])'
> +#! nix-shell -i python3 -p 'python3.withPackages(ps: [ps.numpy])'

@Mic92 I think we shouldn't advertise anymore `-p python3 -p python3.numpy` because that works because of the shell hook which, in my opinion, is something for `nix-shell` development, and not for just creating an environment.
