From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyspice: init at 1.4.3
Date: Sat, 08 Aug 2020 23:12:02 +0000
Message-ID: <88688.rc467513489@nixpkgs.nixlore.dev>
In-Reply-To: <88688.patch.dff4eac27517@nixpkgs.nixlore.dev>
References: <88688@nixpkgs.nixlore.dev> <88688.patch.dff4eac27517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88688#discussion_r467513489
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyspice/default.nix b/pkgs/development/python-modules/pyspice/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  version = "1.4.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1j7si4jrrdf13070dcl4qr19rpxnnlqq4ygnqgzpq4whdcfp398q";
> +  };
> +
> +  buildInputs = [

python packages need to go on propagatedBuildInputs
```suggestion
  propagatedBuildInputs = [
```
