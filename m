From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dash: init at 1.3.0
Date: Thu, 19 Sep 2019 18:19:51 +0000
Message-ID: <69110.rc326317469@nixpkgs.nixlore.dev>
In-Reply-To: <69110.patch.43a6a2082637@nixpkgs.nixlore.dev>
References: <69110@nixpkgs.nixlore.dev> <69110.patch.43a6a2082637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69110#discussion_r326317469
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dash-core-components/default.nix b/pkgs/development/python-modules/dash-core-components/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "910c158081c337c56c6d0a3f617a5bdb275933ffa513ea4ed2448c682650edf6";
> +  };
> +
> +  doCheck = false; # module tests depend on dash, dash depends on this package
> +
> +  propagatedBuildInputs = [];
> +
> +  meta = with stdenv.lib; {

Could have `with lib;` and change `stdenv` to `lib` at the top
