From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.untangle: init at 1.1.1
Date: Wed, 29 Jan 2020 16:12:33 +0000
Message-ID: <78693.rc372479997@nixpkgs.nixlore.dev>
In-Reply-To: <78693.patch.986f0004f7cd@nixpkgs.nixlore.dev>
References: <78693@nixpkgs.nixlore.dev> <78693.patch.986f0004f7cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78693#discussion_r372479997
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/untangle/default.nix b/pkgs/development/python-modules/untangle/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  pname = "untangle";
> +  version = "1.1.1";
> +  
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "e7cfa1ad57707e6b74cfea8b9fc50f7cbe9bbaf18401cc9d72192002bcd80bcb";
> +  };
> +

add tests please
```suggestion
  
  checkInputs = [ pytest ];
  checkPhase = ''
    pytest tests/
  '';
```

looks like you will have to check out from github to pick up tests as well.

Tests are important to make sure the package still works even after bump it's dependencies
