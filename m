From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Wed, 30 Oct 2019 12:52:34 +0000
Message-ID: <61253.rc340594422@nixpkgs.nixlore.dev>
In-Reply-To: <61253.patch.5a5d24b2bd87@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.patch.5a5d24b2bd87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r340594422
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deeplabcut/default.nix b/pkgs/development/python-modules/deeplabcut/default.nix
> @@ -0,0 +1,144 @@
> [...]
> +  resnet101 = fetchzip {
> +    url = "http://download.tensorflow.org/models/resnet_v1_101_2016_08_28.tar.gz";
> +    sha256 = "0h7b963px3xma936zysj54c8l930h3jyss7jv0gzbxalvxzq459x";
> + };
> +
> +  nativeBuildInputs = [ setuptools_scm curl gzip gnutar];
> +  /* buildInputs = with pkgs; [ tk tcl]; */
> +  propagatedBuildInputs = [ setuptools scipy certifi

You include `setuptools` and `scipy` twice in this list.
