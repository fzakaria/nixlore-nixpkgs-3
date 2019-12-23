From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.bacpypes: init at 0.18.0
Date: Mon, 23 Dec 2019 16:51:24 +0000
Message-ID: <76191.rc360944839@nixpkgs.nixlore.dev>
In-Reply-To: <76191.rc360746710@nixpkgs.nixlore.dev>
References: <76191@nixpkgs.nixlore.dev> <76191.rc360746710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76191#discussion_r360944839
X-GitHub-Login: jonringer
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

or better yet, since you're using pytest. Just exclude the ones that don't work in a the sandbox environment. If they are a legitimate failure due to dependency issues, then that means they are in an invalid state.
