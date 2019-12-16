From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mailman, postorius, and hyperkitty to their respective latest versions
Date: Mon, 16 Dec 2019 19:08:29 +0000
Message-ID: <75782.rc358411925@nixpkgs.nixlore.dev>
In-Reply-To: <75782.patch.e51d3e0f1dff@nixpkgs.nixlore.dev>
References: <75782@nixpkgs.nixlore.dev> <75782.patch.e51d3e0f1dff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75782#discussion_r358411925
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/authheaders/default.nix b/pkgs/development/python-modules/authheaders/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  version = "0.12.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0hf1p6ws3jma608pmcb5qsl58xg33wz2s51qqzi9zix0llcnyc97";
> +  };
> +
> +  propagatedBuildInputs = [ authres dnspython dkimpy publicsuffix ];

```suggestion
  propagatedBuildInputs = [ 
    authres
    dnspython
    dkimpy
    publicsuffix
    ] ++ lib.optionals isPy27 [ ipaddress ];
```
to avoid:
```
  Requirement already satisfied: authres>=1.2.0 in /nix/store/7bxi2wk1p6ppzc8ir9m63ga5xdm2kazn-python2.7-authres-1.2.0/lib/python2.7/site-packages (from authheaders==0.12.1) (1.2.0)
  ERROR: Could not find a version that satisfies the requirement ipaddress (from authheaders==0.12.1) (from versions: none)
  ERROR: No matching distribution found for ipaddress (from authheaders==0.12.1)
```
