From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.wordfreq and dependencies
Date: Tue, 03 Apr 2018 08:15:44 +0000
Message-ID: <37784.rc178744812@nixpkgs.nixlore.dev>
In-Reply-To: <37784.patch.1f82712ee8fa@nixpkgs.nixlore.dev>
References: <37784@nixpkgs.nixlore.dev> <37784.patch.1f82712ee8fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37784#discussion_r178744812
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wordfreq/default.nix b/pkgs/development/python-modules/wordfreq/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +   src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0zbpjghv6z7xlq3445pb7fdbsz71iy4k2hv9lj67574lxmcgsabg";
> +   };
> +
> +  # patch to relax version requirements for regex
> +  # dependency to prevent break in upgrade
> +  patches = [ ./relax-regex-dep.patch ];

I'd prefer using `substituteInPlace` in `postPatch`. Something like
```
postPatch = ''
  substituteInPlace setup.py \
    --replace "regex ==" "regex >="
'';
```
