From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.kubernetes: init at 5.0.0
Date: Mon, 26 Feb 2018 13:45:09 +0000
Message-ID: <35668.rc170594629@nixpkgs.nixlore.dev>
In-Reply-To: <35668.rc170590887@nixpkgs.nixlore.dev>
References: <35668@nixpkgs.nixlore.dev> <35668.rc170590887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35668#discussion_r170594629
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/websockets_client/default.nix b/pkgs/development/python-modules/websockets_client/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  version = "0.46.0";
> +
> +  src = fetchPypi {
> +    inherit version pname;
> +    sha256 = "0f1p9zkzpw0q1cqwnfn788mj3fjqg5z3vsd9pjnz50dk12znngwk";
> +  };
> +
> +  testInputs = [ unittest2 ];

`unittest2` is only needed for python < 2.7, which isn't supported by Nixpkgs. I'd say let's get rid of it.
```
if sys.version_info[0] == 2 and sys.version_info[1] < 7:
        tests_require.append('unittest2==0.8.0')
```
