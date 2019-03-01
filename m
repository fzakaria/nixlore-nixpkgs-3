From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python: qiskit: 0.6.1 -> 0.7.3
Date: Fri, 01 Mar 2019 08:45:38 +0000
Message-ID: <56078.rc261518692@nixpkgs.nixlore.dev>
In-Reply-To: <56078.rc258456037@nixpkgs.nixlore.dev>
References: <56078@nixpkgs.nixlore.dev> <56078.rc258456037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56078#discussion_r261518692
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-terra/default.nix b/pkgs/development/python-modules/qiskit-terra/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "9cc57da08896627d0f34cf6ae76bd3358a5e6e155f612137ff343dd787134720";
> +  };
> +
> +  patches = [
> +    ./marshmallow-polyfield.patch

You should still open an upstream PR because our next automatic upgrade will break qiskit-terra otherwise.
