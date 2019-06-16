From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.toggl-cli: init at 2.1.0 (and its dependencies)
Date: Sun, 16 Jun 2019 19:12:26 +0000
Message-ID: <63092.rc294096729@nixpkgs.nixlore.dev>
In-Reply-To: <63092.patch.d624a26c6a15@nixpkgs.nixlore.dev>
References: <63092@nixpkgs.nixlore.dev> <63092.patch.d624a26c6a15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63092#discussion_r294096729
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inquirer/default.nix b/pkgs/development/python-modules/inquirer/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    inherit pname version;
> +    sha256 = "01lf51y3bxsxkghbdk9hr42yvihpwi2s5zpxnra3bx41r35msvjz";
> +  };
> +
> +  propagatedBuildInputs = [ python-editor readchar blessings ];
> +
> +  # No real changes in 2.0.0...e0edfa3
> +  preConfigure = ''

```suggestion
  postPatch = ''
```
