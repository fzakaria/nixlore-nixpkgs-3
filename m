From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.4.11 -> 0.4.12
Date: Wed, 05 Jul 2017 17:53:30 +0000
Message-ID: <27150.rc125713449@nixpkgs.nixlore.dev>
In-Reply-To: <27150.patch.5b9f4e160d3e@nixpkgs.nixlore.dev>
References: <27150@nixpkgs.nixlore.dev> <27150.patch.5b9f4e160d3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27150#discussion_r125713449
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/solc/default.nix b/pkgs/development/compilers/solc/default.nix
> @@ -1,28 +1,30 @@
> [...]
> +let version = "0.4.12"; in
> +
> +let jsoncppURL = https://github.com/open-source-parsers/jsoncpp/archive/1.7.7.tar.gz; in
>  let jsoncpp = fetchzip {
> -  url = https://github.com/open-source-parsers/jsoncpp/archive/1.7.7.tar.gz;
> +  url = jsoncppURL;
>    sha256 = "0jz93zv17ir7lbxb3dv8ph2n916rajs8i96immwx9vb45pqid3n0";
>  }; in

Just a small stylistic comment - was there a reason to prefer this style over:

```
let rev = "194ff033ae44944ac59aa7bd3da89ba94ec5893c";
    sha256 = "0gkg3nay0625qmhxxxax1d1c4dl554ri3pkwd12qfg6g1w6j04w7";
    version = "0.4.12";
    jsoncppURL = https://github.com/open-source-parsers/jsoncpp/archive/1.7.7.tar.gz;
    ... rest of the bindings ...
in
```

which I find bit cleaner compared to nested let expressions.
