From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] py-radix: init at version 0.10.0
Date: Mon, 13 May 2019 20:19:06 +0000
Message-ID: <61251.rc283518510@nixpkgs.nixlore.dev>
In-Reply-To: <61251.patch.70d4f8bab786@nixpkgs.nixlore.dev>
References: <61251@nixpkgs.nixlore.dev> <61251.patch.70d4f8bab786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61251#discussion_r283518510
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-radix/default.nix b/pkgs/development/python-modules/py-radix/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, fetchFromGitHub
> +, coverage
> +, nose
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "py-radix";
> +  version = "v0.10.0";

```suggestion
  version = "0.10.0";
```
Sorry I missed this before.
Version number must start with a digit, otherwise Nix will see the package as being named `py-radix-v`
