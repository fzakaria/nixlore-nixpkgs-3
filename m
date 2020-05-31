From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.XMLRPCLite: init at 0.717
Date: Sun, 31 May 2020 14:41:18 +0000
Message-ID: <86780.rc432953783@nixpkgs.nixlore.dev>
In-Reply-To: <86780.patch.f8ba613f10a7@nixpkgs.nixlore.dev>
References: <86780@nixpkgs.nixlore.dev> <86780.patch.f8ba613f10a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86780#discussion_r432953783
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -21202,6 +21202,20 @@ let
> [...]
>  
> +  XMLRPCLite = buildPerlPackage {
> +    pname = "XMLRPC-Lite";
> +    version = "0.717";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/P/PH/PHRED/XMLRPC-Lite-0.717.tar.gz";
> +      sha256 = "0925md6jhzgpsibwgny4my461b2wngm8dhxlcry8pbqzrgrab7rs";
> +    };

```suggestion
    };
    # Remove network test which is not skipped correctly on darwin
    preCheck = "rm t/26-xmlrpc.t"; 
```
