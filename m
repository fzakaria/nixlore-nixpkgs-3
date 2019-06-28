From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add python packages
Date: Fri, 28 Jun 2019 00:02:23 +0000
Message-ID: <63692.rc298412979@nixpkgs.nixlore.dev>
In-Reply-To: <63692.patch.43a1ed0415e0@nixpkgs.nixlore.dev>
References: <63692@nixpkgs.nixlore.dev> <63692.patch.43a1ed0415e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63692#discussion_r298412979
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyvirtualdisplay/default.nix b/pkgs/development/python-modules/pyvirtualdisplay/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1ankzn4d3akm3dkbsl1w988kjgad07lp3brh1kkwn9v75pm073b5";
> +  };
> +
> +  propagatedBuildInputs = [ EasyProcess ];
> +  checkInputs = [ entrypoint2 nose pathpy pillow pyscreenshot ];
> +
> +  checkPhase = "nosetests -v .";

```suggestion
  checkPhase = ''
    runPhase preCheck
    nosetests -v .
    runPhase postCheck
  '';
```

So that we don't lose the pre and post phases :)
