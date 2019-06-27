From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galario: init at 1.2.1
Date: Thu, 27 Jun 2019 18:56:53 +0000
Message-ID: <63853.rc298323005@nixpkgs.nixlore.dev>
In-Reply-To: <63853@nixpkgs.nixlore.dev>
References: <63853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63853#discussion_r298323005
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/galario/default.nix b/pkgs/applications/science/astronomy/galario/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  '';
> +
> +  preCheck = ''
> +    ${if stdenv.isDarwin then "export DYLD_LIBRARY_PATH=$(pwd)/src/" else "export LD_LIBRARY_PATH=$(pwd)/src/"}
> +    ${if enablePython then "sed -i -e 's|^#!.*|#!${stdenv.shell}|' python/py.test.sh" else ""}
> +  '';
> +
> +  doCheck = true;

Nice, thanks for making them work!
