From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyu2f: init at 0.1.4
Date: Thu, 20 Dec 2018 20:54:35 +0000
Message-ID: <52590.rc243414434@nixpkgs.nixlore.dev>
In-Reply-To: <52590.rc243412735@nixpkgs.nixlore.dev>
References: <52590@nixpkgs.nixlore.dev> <52590.rc243412735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52590#discussion_r243414434
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyu2f/default.nix b/pkgs/development/python-modules/pyu2f/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  # the tests fail with weird error when OS is detected as Windows
> +  doCheck = false;
> +
> +  meta = {
> +    description = "U2F host library for interacting with a U2F device over USB.";
> +    homepage = https://github.com/google/pyu2f/;
> +    license = lib.licenses.apache;

Also the correct attribute for this license would be `asl20`.
See https://github.com/NixOS/nixpkgs/blob/7b26a5843e3719b2268c8c1664102c7994f82926/lib/licenses.nix#L73
