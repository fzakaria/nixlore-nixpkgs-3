From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devpi-client: 4.1.0 -> 5.0.0
Date: Tue, 08 Oct 2019 15:47:02 +0000
Message-ID: <70721.rc332590825@nixpkgs.nixlore.dev>
In-Reply-To: <70721.patch.1667fe232f56@nixpkgs.nixlore.dev>
References: <70721@nixpkgs.nixlore.dev> <70721.patch.1667fe232f56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70721#discussion_r332590825
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/devpi-client/default.nix b/pkgs/development/tools/devpi-client/default.nix
> @@ -1,40 +1,66 @@
> [...]
> +
> +  propagatedBuildInputs = [ py devpi-common pluggy setuptools ];
> +
> +  checkInputs = [
> +    pytest pytest-flake8 webtest mock
> +    devpi-server tox
> +    sphinx wheel git mercurial
> +    setuptools

since setuptools is in propagatedBuildInputs, you should (in theory), be able to remove this.
