From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mbed-cli: 1.9.1 -> 1.10.2
Date: Fri, 10 Jan 2020 21:00:12 +0000
Message-ID: <68947.rc365428150@nixpkgs.nixlore.dev>
In-Reply-To: <68947.patch.cc36f0135e2d@nixpkgs.nixlore.dev>
References: <68947@nixpkgs.nixlore.dev> <68947.patch.cc36f0135e2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68947#discussion_r365428150
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mbed-os-tools/default.nix b/pkgs/development/python-modules/mbed-os-tools/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = https://github.com/ARMmbed/mbed-os-tools;
> +    description = "List processing tools and functional utilities";
> +    license = licenses.apache2;

```suggestion
    license = licenses.asl20;
```

to avoid:
```
error: while querying the derivation named 'mbed-cli-1.10.1':
while evaluating the attribute 'out.outPath' at /home/jon/.cache/nix-review/pr-68947/nixpkgs/lib/customisation.nix:151:13:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'mbed-cli-1.10.1' at /home/jon/.cache/nix-review/pr-68947/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:105:3:
while evaluating the attribute 'out.outPath' at /home/jon/.cache/nix-review/pr-68947/nixpkgs/lib/customisation.nix:151:13:
while evaluating 'assertValidity' at /home/jon/.cache/nix-review/pr-68947/nixpkgs/pkgs/stdenv/generic/check-meta.nix:247:20, called from /home/jon/.cache/nix-review/pr-68947/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:278:18:
while evaluating 'checkValidity' at /home/jon/.cache/nix-review/pr-68947/nixpkgs/pkgs/stdenv/generic/check-meta.nix:228:19, called from /home/jon/.cache/nix-review/pr-68947/nixpkgs/pkgs/stdenv/generic/check-meta.nix:248:18:
while evaluating anonymous function at /home/jon/.cache/nix-review/pr-68947/nixpkgs/pkgs/stdenv/generic/check-meta.nix:41:56, called from /home/jon/.cache/nix-review/pr-68947/nixpkgs/pkgs/stdenv/generic/check-meta.nix:231:13:
while evaluating 'toList' at /home/jon/.cache/nix-review/pr-68947/nixpkgs/lib/lists.nix:283:12, called from /home/jon/.cache/nix-review/pr-68947/nixpkgs/pkgs/stdenv/generic/check-meta.nix:42:71:
while evaluating the attribute 'meta.license' at /home/jon/.cache/nix-review/pr-68947/nixpkgs/pkgs/development/python-modules/mbed-os-tools/default.nix:34:5:
attribute 'apache2' missing, at /home/jon/.cache/nix-review/pr-68947/nixpkgs/pkgs/development/python-modules/mbed-os-tools/default.nix:34:15
```
