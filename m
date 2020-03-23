From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.opuslib: init at 3.0.3
Date: Mon, 23 Mar 2020 16:38:45 +0000
Message-ID: <83221.rc396591819@nixpkgs.nixlore.dev>
In-Reply-To: <83221.patch.d625a6a64fa8@nixpkgs.nixlore.dev>
References: <83221@nixpkgs.nixlore.dev> <83221.patch.d625a6a64fa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83221#discussion_r396591819
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opuslib/default.nix b/pkgs/development/python-modules/opuslib/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  nose,
> +  stdenv,
> +  substituteAll,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "opuslib";
> +  version = "3.0.3";

```suggestion
  version = "3.0.3";
  disabled = isPy27;
```
