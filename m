From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkchecker: 9.3 -> 9.3.1
Date: Fri, 02 Mar 2018 20:13:13 +0000
Message-ID: <36228.rc171951626@nixpkgs.nixlore.dev>
In-Reply-To: <36228.patch.93752a8eebfe@nixpkgs.nixlore.dev>
References: <36228@nixpkgs.nixlore.dev> <36228.patch.93752a8eebfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36228#discussion_r171951626
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/linkchecker/default.nix b/pkgs/tools/networking/linkchecker/default.nix
> @@ -1,22 +1,36 @@
> [...]
> +  version = "9.3.1";
>  
>    buildInputs = with python2Packages ; [ pytest ];
> -  propagatedBuildInputs = with python2Packages ; [ requests ] ++ [ gettext ];
> +  propagatedBuildInputs = with python2Packages;[ 
> +    # pin requests version until next release.
> +    # see: https://github.com/linkcheck/linkchecker/issues/76
> +    (requests.overridePythonAttrs(old: rec {

Please have a look at https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/home-assistant/default.nix for how to pin dependency version.
