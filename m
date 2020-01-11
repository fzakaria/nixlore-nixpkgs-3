From: "ktrsoft" <ktrsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.avro-python3: init at 1.8.2
Date: Sat, 11 Jan 2020 08:26:43 +0000
Message-ID: <77379.rc365508454@nixpkgs.nixlore.dev>
In-Reply-To: <77379.rc364810725@nixpkgs.nixlore.dev>
References: <77379@nixpkgs.nixlore.dev> <77379.rc364810725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77379#discussion_r365508454
X-GitHub-Login: ktrsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/avro-python3/default.nix b/pkgs/development/python-modules/avro-python3/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  pname = "avro-python3";
> +  version = "1.8.2";
> +  disabled = !isPy3k;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "f82cf0d66189600b1e6b442f650ad5aca6c189576723dcbf6f9ce096eab81bd6";
> +  };

If we try to fetch from github, then lot of other languages(like java, c, c++, ...) code is coming, which is not relevant.
