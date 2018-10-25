From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homely: init at 0.15.3
Date: Thu, 25 Oct 2018 06:41:58 +0000
Message-ID: <49054.rc228049978@nixpkgs.nixlore.dev>
In-Reply-To: <49054.patch.d2b96b1028fd@nixpkgs.nixlore.dev>
References: <49054@nixpkgs.nixlore.dev> <49054.patch.d2b96b1028fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49054#discussion_r228049978
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/homely/default.nix b/pkgs/applications/misc/homely/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = pythonPackages.fetchPypi {
> +    inherit pname version;
> +    sha256 = "2aa7461b583660bf8d9ad776c184fa7a1272141a5c0faaf78a76bc3e8c39db6d";
> +  };
> +
> +  buildInputs = with pythonPackages; [ attrs setuptools_scm ];
> +  propagatedBuildInputs = with pythonPackages; [
> +                        requests

Please indent these using two spaces, like in the rest of the expression.
