From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyu2f: init at 0.1.4
Date: Thu, 20 Dec 2018 20:48:24 +0000
Message-ID: <52590.rc243412634@nixpkgs.nixlore.dev>
In-Reply-To: <52590.patch.53ed1eca1237@nixpkgs.nixlore.dev>
References: <52590@nixpkgs.nixlore.dev> <52590.patch.53ed1eca1237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52590#discussion_r243412634
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyu2f/default.nix b/pkgs/development/python-modules/pyu2f/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  propagatedBuildInputs = [ six ];
> +
> +  buildInputs = [ six mock pyfakefs unittest2 ];
> +
> +  # the tests fail with weird error when OS is detected as Windows
> +  doCheck = false;
> +
> +  meta = {

```suggestion
  meta = with lib; {
```

This brings lib into the scope of the following set.
