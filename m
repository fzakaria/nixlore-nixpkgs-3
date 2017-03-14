From: "plumps" <plumps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vulnix: init at 1.2.2
Date: Tue, 14 Mar 2017 12:16:50 +0000
Message-ID: <23863.rc105891005@nixpkgs.nixlore.dev>
In-Reply-To: <23863.rc105842758@nixpkgs.nixlore.dev>
References: <23863@nixpkgs.nixlore.dev> <23863.rc105842758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23863#discussion_r105891005
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vulnix/requirements.nix b/pkgs/tools/security/vulnix/requirements.nix
> @@ -0,0 +1,531 @@
> [...]
> +      license = licenses.mit;
> +      description = "the modular source code checker: pep8, pyflakes and co";
> +    };
> +  };
> +
> +
> +
> +  lxml = buildPythonPackage {

We have the habit to pin down versions of dependent packages. 

setup.py:
```
install_requires=[
        'click==6.6',
        'colorama==0.3.7',
        'lxml==3.7.0',
        'pyyaml==3.11',
        'requests==2.10.0',
        'ZODB==5.1.1',
    ],
```
If there are recommendations to override those in setup.py, I'd like to know them. I am really uncertain about the pattern of dependence on external packages vs. nixpkgs' ones.
