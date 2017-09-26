From: "gabesoft" <gabesoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bcolz init at 1.1.2
Date: Tue, 26 Sep 2017 14:55:45 +0000
Message-ID: <29627.rc141082414@nixpkgs.nixlore.dev>
In-Reply-To: <29627.rc140976195@nixpkgs.nixlore.dev>
References: <29627@nixpkgs.nixlore.dev> <29627.rc140976195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29627#discussion_r141082414
X-GitHub-Login: gabesoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bcolz/default.nix b/pkgs/development/python-modules/bcolz/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    disabled = !(isPy35 || isPy27);
> +
> +    src = fetchPypi {
> +      inherit pname version;
> +      sha256 = "0ws0b9p1r4gcxic7fm8clm2q2ily3bd6i4giczw4s6gv5ilk7ds2";
> +    };
> +
> +    doCheck = isPy27;

I could only get the tests to pass on python2
