From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipreqs: init at 0.4.9 | pythonPackage.yarg: init at 0.1.9
Date: Thu, 27 Dec 2018 15:26:18 +0000
Message-ID: <52647.rc244173093@nixpkgs.nixlore.dev>
In-Reply-To: <52647.patch.14840a99b14f@nixpkgs.nixlore.dev>
References: <52647@nixpkgs.nixlore.dev> <52647.patch.14840a99b14f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52647#discussion_r244173093
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yarg/default.nix b/pkgs/development/python-modules/yarg/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    inherit pname version;
> +    sha256 = "55695bf4d1e3e7f756496c36a69ba32c40d18f821e38f61d028f6049e5e15911";
> +  };  
> +
> +  propagatedBuildInputs = [ requests ];
> +
> +  # tests requires tox / requires sysctl commands
> +  doCheck = false;

I don't think so. Just add appropriate `checkInputs` (https://github.com/kura/yarg/blob/25ae5e049722d51c7c00239a597f5df1a7ee2a94/tox.ini#L5-L7) and put
```
checkPhase = ''
  nosetests
'';
```
