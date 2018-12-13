From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.manhole: init at 1.5.0
Date: Thu, 13 Dec 2018 08:05:15 +0000
Message-ID: <51929.rc241302098@nixpkgs.nixlore.dev>
In-Reply-To: <51929.patch.e7ec6cdf1183@nixpkgs.nixlore.dev>
References: <51929@nixpkgs.nixlore.dev> <51929.patch.e7ec6cdf1183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51929#discussion_r241302098
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manhole/default.nix b/pkgs/development/python-modules/manhole/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  version = "1.5.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "11ivy8qiv87jl2lc1ldhv9dc4jwf3hz7wysdfiagdcd9kkd48v8m";
> +  };
> +
> +  checkInputs = [ pytest requests process-tests ];

~I suppose `requests` is not needed anymore since you disabled the test ?~
EDIT: It is since it is imported at the top: https://github.com/ionelmc/python-manhole/blob/cfb7f3f85376cf2d23574f91bf9c819339aced77/tests/test_manhole.py#L14
