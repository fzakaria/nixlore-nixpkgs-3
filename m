From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.easysnmp: init at 0.2.5; python3Packages.poster3: init at 0.8.1
Date: Thu, 15 Aug 2019 16:45:42 +0000
Message-ID: <66645.rc314398514@nixpkgs.nixlore.dev>
In-Reply-To: <66645.patch.8abfbb93ddd0@nixpkgs.nixlore.dev>
References: <66645@nixpkgs.nixlore.dev> <66645.patch.8abfbb93ddd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66645#discussion_r314398514
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/easysnmp/default.nix b/pkgs/development/python-modules/easysnmp/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  installPhase= ''
> +    dst=$out/${python.sitePackages}
> +    mkdir -p $dst
> +    export PYTHONPATH="$dst:$PYTHONPATH"
> +    python setup.py install --prefix=$out
> +  '';
> +
> +  # I can't get tests to pass, even running by hand. This library needs maintenance.

probably want to avoid the first person, and use the passive voice
```suggestion
  # Unable to get tests to pass, even running by hand. The pytest tests have become stale.
```
