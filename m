From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] django-maintenance-mode: init at 0.13.1
Date: Tue, 09 Jul 2019 20:37:54 +0000
Message-ID: <64520.rc301782873@nixpkgs.nixlore.dev>
In-Reply-To: <64520.patch.91364bd28b25@nixpkgs.nixlore.dev>
References: <64520@nixpkgs.nixlore.dev> <64520.patch.91364bd28b25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64520#discussion_r301782873
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-maintenance-mode/default.nix b/pkgs/development/python-modules/django-maintenance-mode/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "0.13.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "16yfw85r6my14vbrf9g2hj5p7ivgjvrd16s9prsjzqj9k8qikch2";
> +  };
> +
> +  doCheck = false;

The tests just aren't included in the pypi package - they run fine if you fetch the source from github instead:

```
  src = fetchFromGitHub {
    owner = "fabiocaccamo";
    repo = pname;
    rev = version;
    sha256 = "06li0rbfc8f68y472dvp95sb5c9s5b15a4zjb2xdi5a7fndra4lr";
  };
```

Also note that the latest available version is 0.13.3
