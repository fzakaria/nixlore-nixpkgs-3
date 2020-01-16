From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluidasserts: init at 20.1.22554
Date: Thu, 16 Jan 2020 23:36:10 +0000
Message-ID: <77787.rc367704244@nixpkgs.nixlore.dev>
In-Reply-To: <77787.rc367700064@nixpkgs.nixlore.dev>
References: <77787@nixpkgs.nixlore.dev> <77787.rc367700064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77787#discussion_r367704244
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3242,6 +3242,8 @@ in
>      stdenv = gccStdenv;
>    };
>  
> +  fluidasserts = with python37Packages; toPythonApplication fluidasserts;

I think I'm doing it exactly as the documentation says:

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#topythonapplication-function

put the library in python-modules, use toPythonApp in all-packages

what's the correct way to add something that is both app and library ?
