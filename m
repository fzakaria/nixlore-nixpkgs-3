From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mautrix-telegram: init at 0.4.0.post1
Date: Tue, 29 Jan 2019 23:22:48 +0000
Message-ID: <54893.rc252060199@nixpkgs.nixlore.dev>
In-Reply-To: <54893.rc252035218@nixpkgs.nixlore.dev>
References: <54893@nixpkgs.nixlore.dev> <54893.rc252035218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54893#discussion_r252060199
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/future-fstrings/default.nix b/pkgs/development/python-modules/future-fstrings/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    sha256 = "891c5d5f073b3e3ff686bebde0a4c45c479065f45c8cbd6de19323d5a50738a8";
> +  };
> +
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/asottile/future-fstrings;
> +    description = "A backport of fstrings to python<3.6";

~However I don't see the impact of this option as I can still build it with python 3.7~

~As well as other example across nixpkgs: https://github.com/NixOS/nixpkgs/blob/2ecf0b716e4a46c2e235ff4749bea1894d59002d/pkgs/development/python-modules/dugong/default.nix#L7~

Sorry for the noise but the disabling logic was inverted, it should be enabled for python<3.6

Now the problem is that mautrix-telegram will not build without this package (even with python >= 3.6)

Also mautrix packages seems broken without it even with python>=3.6
