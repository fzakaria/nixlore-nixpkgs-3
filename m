From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioinflux: init at 0.9.0
Date: Wed, 09 Oct 2019 23:14:48 +0000
Message-ID: <70840.rc333272475@nixpkgs.nixlore.dev>
In-Reply-To: <70840.patch.6d641f303240@nixpkgs.nixlore.dev>
References: <70840@nixpkgs.nixlore.dev> <70840.patch.6d641f303240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70840#discussion_r333272475
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioinflux/default.nix b/pkgs/development/python-modules/aioinflux/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +# , lz4
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "aioinflux";
> +  version = "0.9.0";
> +
> +  disabled = !(pythonAtLeast "3.6");

already a function for this :)
```suggestion
  disabled = pythonOlder "3.6";
```
