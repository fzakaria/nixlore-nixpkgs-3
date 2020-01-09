From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.avro-python3: init at 1.8.2
Date: Thu, 09 Jan 2020 15:43:04 +0000
Message-ID: <77379.rc364810725@nixpkgs.nixlore.dev>
In-Reply-To: <77379.patch.a2a0927269a6@nixpkgs.nixlore.dev>
References: <77379@nixpkgs.nixlore.dev> <77379.patch.a2a0927269a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77379#discussion_r364810725
X-GitHub-Login: jonringer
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

looks like the source distribution doesn't contain tests, it would be prefereable to check out from git hub. E.g fetchFromGitHub
