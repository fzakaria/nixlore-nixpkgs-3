From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.easysnmp: init at 0.2.5; python3Packages.poster3: init at 0.8.1
Date: Mon, 19 Aug 2019 19:14:04 +0000
Message-ID: <66645.rc315368575@nixpkgs.nixlore.dev>
In-Reply-To: <66645.rc314396998@nixpkgs.nixlore.dev>
References: <66645@nixpkgs.nixlore.dev> <66645.rc314396998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66645#discussion_r315368575
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/easysnmp/default.nix b/pkgs/development/python-modules/easysnmp/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  patches = [./easysnmp.patch];
> +
> +  buildPhase = ''
> +    python setup.py build --basedir=${pkgs.net_snmp}/bin
> +  '';
> +
> +  installPhase= ''

it's because you're overriding the buildPhase, buildPhase normally builds a wheel which would be `python setup.py build bdist_wheel`

this worked:
```

  buildPhase = ''
    python setup.py build bdist_wheel --basedir=${net_snmp}/bin
  '';

  # Unable to get tests to pass, even running by hand. The pytest tests have
  # become stale.
  doCheck = false;

```
