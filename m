From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.hiyapyco: init at 0.4.16
Date: Thu, 28 May 2020 00:37:55 +0000
Message-ID: <88871.rc431519412@nixpkgs.nixlore.dev>
In-Reply-To: <88871.rc431466701@nixpkgs.nixlore.dev>
References: <88871@nixpkgs.nixlore.dev> <88871.rc431466701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88871#discussion_r431519412
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hiyapyco/default.nix b/pkgs/development/python-modules/hiyapyco/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1qb7fb90jzpzx84adzwsabxq4hb5nc44szxn08nxkr2flzp1kvpz";
> +  };
> +
> +  propagatedBuildInputs = [ pyyaml jinja2 ];
> +
> +  meta = with lib; {

Good point. Apparently, the Pypi version does not include all the dependencies to run the test. I've switched to the source [from Github](https://github.com/zerwes/hiyapyco) and the tests are now executed. LGTM on Python 2 and 3.
