From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fdroidserver: 2016-05-31 -> 1.1
Date: Mon, 28 Jan 2019 15:11:05 +0000
Message-ID: <54813.rc251454531@nixpkgs.nixlore.dev>
In-Reply-To: <54813.patch.48377df06390@nixpkgs.nixlore.dev>
References: <54813@nixpkgs.nixlore.dev> <54813.patch.48377df06390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54813#discussion_r251454531
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-vagrant/default.nix b/pkgs/development/python-modules/python-vagrant/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  pname = "python-vagrant";
> +
> +  src = fetchPypi {
> +      inherit pname version;
> +      sha256 = "1ikrh6canhcxg5y7pzmkcnnydikppv7s6sm9prfx90nk0ac8m6mg";
> +  };
> +
> +  checkInputs = [ vagrant ];

```suggestion
```
You should instead patch the executable path here: https://github.com/todddeluca/python-vagrant/blob/master/vagrant/__init__.py#L128-L129
