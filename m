From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] 3to2: init at 1.1.1
Date: Tue, 25 Apr 2017 06:48:56 +0000
Message-ID: <25202.rc113117968@nixpkgs.nixlore.dev>
In-Reply-To: <25202.patch.c30a9acb16d6@nixpkgs.nixlore.dev>
References: <25202@nixpkgs.nixlore.dev> <25202.patch.c30a9acb16d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25202#discussion_r113117968
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/3to2/default.nix b/pkgs/development/python-modules/3to2/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  checkInputs = [ pytest ];
> +
> +  checkPhase = ''
> +    py.test lib3to2/tests
> +  '';
> +
> +  # Test failing due to upstream issue (https://bitbucket.org/amentajo/lib3to2/issues/50/testsuite-fails-with-new-python-35)
> +  doCheck = false;

and if you run it with other versions of Python?
