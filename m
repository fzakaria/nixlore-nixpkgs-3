From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] handbrake: allow building from checkout
Date: Tue, 19 May 2020 14:15:36 +0000
Message-ID: <88127.rc427335837@nixpkgs.nixlore.dev>
In-Reply-To: <88127.patch.423296fc3543@nixpkgs.nixlore.dev>
References: <88127@nixpkgs.nixlore.dev> <88127.patch.423296fc3543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88127#discussion_r427335837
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

Wait are we sure this is reproducible? It will be only if the "modtime" of the file stays the same? Maybe try:

https://github.com/HandBrake/HandBrake/blob/0b6b6847631881bd16027c90b079c06adadf666f/make/configure.py#L890
