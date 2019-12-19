From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wfuzz: init at 2.4.2
Date: Thu, 19 Dec 2019 21:44:34 +0000
Message-ID: <76058.rc360132102@nixpkgs.nixlore.dev>
In-Reply-To: <76058.patch.b20fb659c248@nixpkgs.nixlore.dev>
References: <76058@nixpkgs.nixlore.dev> <76058.patch.b20fb659c248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76058#discussion_r360132102
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wfuzz/default.nix b/pkgs/development/python-modules/wfuzz/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    chardet
> +    future
> +    pycurl
> +    six
> +  ];
> +

looks like tests aren't ran, please add by checking out from github:
```suggestion
  # taken from .travis.yml
  checkPhase = ''
    ${python.interpreter} -m unittest discover tests/
  ''
```
