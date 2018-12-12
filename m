From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.secretstorage: 2.3.1 -> 3.1.0
Date: Wed, 12 Dec 2018 10:53:55 +0000
Message-ID: <51904.rc240966782@nixpkgs.nixlore.dev>
In-Reply-To: <51904.patch.9f66479ffcb8@nixpkgs.nixlore.dev>
References: <51904@nixpkgs.nixlore.dev> <51904.patch.9f66479ffcb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51904#discussion_r240966782
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jeepney/default.nix b/pkgs/development/python-modules/jeepney/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, tornado_4
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "jeepney";
> +  version = "0.4";
> +
> +  disabled = !(pythonAtLeast "3.5");

```suggestion
  disabled = pythonOlder "3.5";
```
