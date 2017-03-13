From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pip tools
Date: Mon, 13 Mar 2017 14:00:17 +0000
Message-ID: <23801.rc105665824@nixpkgs.nixlore.dev>
In-Reply-To: <23801@nixpkgs.nixlore.dev>
References: <23801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23801#discussion_r105665824
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/first.nix b/pkgs/development/python-modules/first.nix
> @@ -0,0 +1,20 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0pn9hl2y0pz61la1xhkdz6vl9i2dg3nh0ksizcf0f9ybh8sxxcrv";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "The function you always missed in Python";
> +    homepage = https://github.com/hynek/first/;

Somebody did all this work to publish a function as trivial as `first`? Wow. 
Why would you want to use this instead of `toolz.first` along with `filter? 

Anyway, `doCheck = false;` is missing because the tests aren't included in the archive.
