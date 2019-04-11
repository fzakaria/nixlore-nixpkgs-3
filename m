From: "sveitser" <sveitser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python.pkgs.pytest-watch: init at 4.2.0
Date: Thu, 11 Apr 2019 04:41:56 +0000
Message-ID: <59295.rc274255560@nixpkgs.nixlore.dev>
In-Reply-To: <59295.rc274248282@nixpkgs.nixlore.dev>
References: <59295@nixpkgs.nixlore.dev> <59295.rc274248282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59295#discussion_r274255560
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-watch/default.nix b/pkgs/development/python-modules/pytest-watch/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "4.2.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1fflnd3varpqy8yzcs451n8h7wmjyx1408qdin5p2qdksl1ny4q6";
> +  };
> +
> +  propagatedBuildInputs = [ colorama docopt watchdog pytest ];

I put it in `propagatedBuildInputs` because `pytest-watch` is importing it.

https://github.com/joeyespo/pytest-watch/blob/2ec7d59e0cc62722fe343fdccc1e6c8f24710844/pytest_watch/config.py#L5
