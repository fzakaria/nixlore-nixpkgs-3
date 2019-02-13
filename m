From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cassandra-driver: 3.15.1 -> 3.16.0 - fix build
Date: Wed, 13 Feb 2019 10:28:04 +0000
Message-ID: <55686.rc256332437@nixpkgs.nixlore.dev>
In-Reply-To: <55686.patch.385b97e9cf2c@nixpkgs.nixlore.dev>
References: <55686@nixpkgs.nixlore.dev> <55686.patch.385b97e9cf2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55686#discussion_r256332437
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cassandra-driver/default.nix b/pkgs/development/python-modules/cassandra-driver/default.nix
> @@ -20,14 +20,25 @@
> [...]
> -    sha256 = "1xcirbvlj00id8269akhk8gy2sv0mlnbgy3nagi32648jwsrcadg";
> +    sha256 = "1gjs2lqy0ba6zhh13a1dhirk59i7lc4zcbl7h50619hdm5kv3g22";
>    };
> 
> -  buildInputs = [ pkgs.libev cython ];
> +  buildInputs = [
> +    pkgs.libev
> +    # Requires 'Cython!=0.25,<0.29,>=0.20'

Could you just mention this will not be required anymore with the next release?
