From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python3 Packages - digi-xbee and srp
Date: Mon, 10 Feb 2020 07:46:38 +0000
Message-ID: <79688.rc376904940@nixpkgs.nixlore.dev>
In-Reply-To: <79688.patch.05082fd8de33@nixpkgs.nixlore.dev>
References: <79688@nixpkgs.nixlore.dev> <79688.patch.05082fd8de33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79688#discussion_r376904940
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/srp/default.nix b/pkgs/development/python-modules/srp/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  propagatedBuildInputs = [ six ];
> +
> +  # Package doesn't distribute tests.
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = ''
> +     This package provides an implementation of the Secure Remote Password protocol (SRP).

description is usually a single line
```suggestion
         description = ''Implementation of the Secure Remote Password protocol (SRP)";
         longDescription = 
           ''This package provides an implementation of the Secure Remote Password protocol (SRP).
           SRP is a cryptographically strong authentication protocol for password-based,
           mutual authentication over an insecure network connection'';
```
