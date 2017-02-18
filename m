From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.wrapPython: fix for paths with spaces
Date: Sat, 18 Feb 2017 21:59:57 +0000
Message-ID: <22962.rc101903575@nixpkgs.nixlore.dev>
In-Reply-To: <22962.patch.7cbe538e942e@nixpkgs.nixlore.dev>
References: <22962@nixpkgs.nixlore.dev> <22962.patch.7cbe538e942e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22962#discussion_r101903575
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/wrap.sh b/pkgs/development/interpreters/python/wrap.sh
> @@ -47,7 +47,7 @@ wrapPythonProgramsIn() {
>      buildPythonPath "$pythonPath"
>  
>      # Find all regular files in the output directory that are executable.
> -    for f in $(find "$dir" -type f -perm -0100); do
> +    find "$dir" -type f -perm -0100 | while read f; do

I wonder if we should go all the way to using `-print0` and `IFS=`?
