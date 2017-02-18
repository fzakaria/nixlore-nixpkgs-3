From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.wrapPython: fix for paths with spaces
Date: Sat, 18 Feb 2017 23:00:00 +0000
Message-ID: <22962.rc101904573@nixpkgs.nixlore.dev>
In-Reply-To: <22962.rc101903575@nixpkgs.nixlore.dev>
References: <22962@nixpkgs.nixlore.dev> <22962.rc101903575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22962#discussion_r101904573
X-GitHub-Login: abbradar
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

I've built and manually inspected `octoprint`. I assume it would fail to make any wrappers if done incorrectly -- a wrapper was there and seemed fine.
