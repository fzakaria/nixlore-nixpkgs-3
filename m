From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.junitparser: init at 1.4.1
Date: Sun, 29 Dec 2019 20:50:17 +0000
Message-ID: <76658.rc361871432@nixpkgs.nixlore.dev>
In-Reply-To: <76658.patch.9e043bd4cbd1@nixpkgs.nixlore.dev>
References: <76658@nixpkgs.nixlore.dev> <76658.patch.9e043bd4cbd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76658#discussion_r361871432
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/junitparser/default.nix b/pkgs/development/python-modules/junitparser/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = version;
> +    sha256 = "16xwayr0rbp7xdg7bzmyf8s7al0dhkbmkcnil66ax7r8bznp5lmp";
> +  };
> +
> +  propagatedBuildInputs = [ future ];
> +
> +  checkPhase = ''
> +    python test.py

to support other interpreters such as pypy
```suggestion
    ${python.interpreter} test.py
```
