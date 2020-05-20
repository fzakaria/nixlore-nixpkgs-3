From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] handbrake: allow building from checkout
Date: Wed, 20 May 2020 07:15:12 +0000
Message-ID: <88127.rc427789798@nixpkgs.nixlore.dev>
In-Reply-To: <88127.rc427335837@nixpkgs.nixlore.dev>
References: <88127@nixpkgs.nixlore.dev> <88127.rc427335837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88127#discussion_r427789798
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -30,35 +30,62 @@
> [...]
> -    sha256 = "0w7jxjrccvxp7g15dv0spildg5apmqp4gwbcqmg58va2gylynvzc";
> +  src = fetchFromGitHub {
> +    owner = "HandBrake";
> +    repo = "HandBrake";
> +    rev = version;
> +    sha256 = "04z3hcy7m5yvma849rlrsx2wdqmkilkl1qds9yrzr2ydpw697f85";
> +    extraPostFetch = ''
> +      echo "DATE=$(date +"%F %T %z" -r $out/NEWS.markdown)" > $out/version.txt

> Running repo-info.sh doesn't work as we don't have a full git checkout - this is the whole reason for generating version.txt manually.

You will be able to run that script if you'll tell `fetchFromGitHub` to `leaveDotgit = true` (I think this is how it's called) and you'll also be able to get rid of the other `echo` commands then. I think this is much cleaner so it's worth a try.
