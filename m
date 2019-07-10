From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django-logentry-admin: init at 1.0.4
Date: Wed, 10 Jul 2019 21:36:37 +0000
Message-ID: <64579.rc302282794@nixpkgs.nixlore.dev>
In-Reply-To: <64579.patch.19149118afc1@nixpkgs.nixlore.dev>
References: <64579@nixpkgs.nixlore.dev> <64579.patch.19149118afc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64579#discussion_r302282794
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-logentry-admin/default.nix b/pkgs/development/python-modules/django-logentry-admin/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1xpqfr02n365vvriamz5a0a90ax2cnvfa1nkl6ai2gawdcaglcq0";
> +  };
> +
> +  # too complicated to setup, requires a running django instance
> +  doCheck = false;

```
  src = fetchFromGitHub {
    owner = "yprez";
    repo = pname;
    rev = "v${version}";
    sha256 = "1ji04qklzhjb7fx6644vzikjb2196rxyi8hrwf2knsz41ndvq1l9";
  };

  checkInputs = [ pytest pytest-django ];
  checkPhase = ''
    rm -r logentry_admin __init__.py
    pytest
  '';
```
