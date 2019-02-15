From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow skipping the use of the PYTHONNOUSERSITE variable
Date: Fri, 15 Feb 2019 07:13:44 +0000
Message-ID: <51641.rc257124767@nixpkgs.nixlore.dev>
In-Reply-To: <51641.patch.a3f24daa7bc5@nixpkgs.nixlore.dev>
References: <51641@nixpkgs.nixlore.dev> <51641.patch.a3f24daa7bc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51641#discussion_r257124767
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -44,6 +44,9 @@
>  # Skip wrapping of python programs altogether
>  , dontWrapPythonPrograms ? false
>  
> +# Skip setting the PYTHONNOUSERSITE environment variable in wrapped programs
> +, skipNoUserSite ? false

Personally I prefer
```
permitUserSite ? false
```
to prevent double negation.
