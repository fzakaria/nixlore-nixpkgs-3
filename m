From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.bacpypes: init at 0.18.0
Date: Mon, 23 Dec 2019 02:03:12 +0000
Message-ID: <76191.rc360746710@nixpkgs.nixlore.dev>
In-Reply-To: <76191.patch.baeff618620e@nixpkgs.nixlore.dev>
References: <76191@nixpkgs.nixlore.dev> <76191.patch.baeff618620e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76191#discussion_r360746710
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bacpypes/default.nix b/pkgs/development/python-modules/bacpypes/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  checkInputs = [ pytest ];
> +  nativeBuildInputs = [ pytestrunner ];
> +  propagatedBuildInputs = [ wheel ];
> +
> +
> +  # Time test fails
> +  doCheck = false;

As the tests are (currently) disabled, the testing frameworks should be commented out in the input-lists since they're not needed atm.
