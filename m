From: "montag451" <montag451@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.humanfriendly: init at 4.18
Date: Sun, 14 Apr 2019 17:08:01 +0000
Message-ID: <59466.rc275165832@nixpkgs.nixlore.dev>
In-Reply-To: <59466.rc275165016@nixpkgs.nixlore.dev>
References: <59466@nixpkgs.nixlore.dev> <59466.rc275165016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59466#discussion_r275165832
X-GitHub-Login: montag451
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/humanfriendly/default.nix b/pkgs/development/python-modules/humanfriendly/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  version = "4.18";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "33ee8ceb63f1db61cce8b5c800c531e1a61023ac5488ccde2ba574a85be00a85";
> +  };
> +
> +  propagatedBuildInputs = [] ++ lib.optional (pythonOlder "3.3") monotonic;

See 4aef43a7771b7d0f7bdd2ff4dfce67579f628f76
