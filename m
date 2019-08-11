From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.simplefix: init at 1.0.12
Date: Sun, 11 Aug 2019 17:08:08 +0000
Message-ID: <66395.rc312747250@nixpkgs.nixlore.dev>
In-Reply-To: <66395.patch.4756d3958b76@nixpkgs.nixlore.dev>
References: <66395@nixpkgs.nixlore.dev> <66395.patch.4756d3958b76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66395#discussion_r312747250
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simplefix/default.nix b/pkgs/development/python-modules/simplefix/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  checkPhase = ''
> +    cd test
> +    ${python.interpreter} -m unittest all
> +  '';
> +
> +  meta = {

personal preference, don't feel strongly about this.
```suggestion
  meta = with lib; {
```
