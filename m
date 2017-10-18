From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build Tensorflow from source
Date: Wed, 18 Oct 2017 11:31:20 +0000
Message-ID: <30434.rc145386341@nixpkgs.nixlore.dev>
In-Reply-To: <30434@nixpkgs.nixlore.dev>
References: <30434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30434#discussion_r145386341
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Theano/default.nix b/pkgs/development/python-modules/Theano/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  '';
> +  doCheck = false;
> +  # takes far too long, also throws "TypeError: sort() missing 1 required positional argument: 'a'"
> +  # when run from the installer, and testing with Python 3.5 hits github.com/Theano/Theano/issues/4276,
> +  # the fix for which hasn't been merged yet.
> +
> +  # keep Nose around since running the tests by hand is possible from Python or bash
> +  buildInputs = [ nose ];

checkInputs
