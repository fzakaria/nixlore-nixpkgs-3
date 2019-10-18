From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.phik: init at 0.9.8
Date: Fri, 18 Oct 2019 14:42:59 +0000
Message-ID: <71248.rc336526498@nixpkgs.nixlore.dev>
In-Reply-To: <71248.patch.e22d5c10edab@nixpkgs.nixlore.dev>
References: <71248@nixpkgs.nixlore.dev> <71248.patch.e22d5c10edab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71248#discussion_r336526498
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phik/default.nix b/pkgs/development/python-modules/phik/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +, numba
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "phik";
> +  version = "0.9.8";
> +  format = "wheel";
> +

generally, we would declare that it's disabled here, and remove the disableIf in top-level/python-modules.nix
```suggestion
  disabled = !isPy3k;
```
