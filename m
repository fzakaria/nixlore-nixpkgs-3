From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-crecord: init at 20161216.0
Date: Sun, 15 Jan 2017 13:07:03 +0000
Message-ID: <21903.rc96137397@nixpkgs.nixlore.dev>
In-Reply-To: <21903.patch.7adf2ff42ec3@nixpkgs.nixlore.dev>
References: <21903@nixpkgs.nixlore.dev> <21903.patch.7adf2ff42ec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21903#discussion_r96137397
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-crecord/default.nix b/pkgs/applications/version-management/git-crecord/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "andrewshadura";
> +    repo = "git-crecord";
> +    rev = version;
> +    sha256 = "0v3y90zi43myyi4k7q3892dcrbyi9dn2q6xgk12nw9db9zil269i";
> +  };
> +
> +  buildInput = with pythonPackages; [ docutils ];

`propagatedBuildInputs` is usually used for python.
