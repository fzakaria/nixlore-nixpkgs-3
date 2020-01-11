From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.bacpypes: init at 0.18.0
Date: Sat, 11 Jan 2020 22:18:27 +0000
Message-ID: <76191.rc365545005@nixpkgs.nixlore.dev>
In-Reply-To: <76191.rc360746710@nixpkgs.nixlore.dev>
References: <76191@nixpkgs.nixlore.dev> <76191.rc360746710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76191#discussion_r365545005
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bacpypes/default.nix b/pkgs/development/python-modules/bacpypes/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  checkInputs = [ pytest ];
> +  nativeBuildInputs = [ pytestrunner ];
> +  propagatedBuildInputs = [ wheel ];
> +
> +
> +  # Time test fails
> +  doCheck = false;

using pytest, you can do 
```
    pytest path/to/test/dir --ignore=path/to/test/ignore.py -k 'not some_wierd_test_name'
```
