From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.yubico-client: init at 1.10.0
Date: Thu, 31 Jan 2019 04:06:46 +0000
Message-ID: <54973.rc252529093@nixpkgs.nixlore.dev>
In-Reply-To: <54973.patch.1ad85dd41d12@nixpkgs.nixlore.dev>
References: <54973@nixpkgs.nixlore.dev> <54973.patch.1ad85dd41d12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54973#discussion_r252529093
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yubico-client/default.nix b/pkgs/development/python-modules/yubico-client/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0skkmrpvpb1pwyqjf3lh9vq46xagvwdx9kagpdbba2v5dgrk34d1";
> +  };
> +
> +  propagatedBuildInputs = [ requests ];
> +
> +  doCheck = false;

We'd like to enable tests. Why have they been disabled?
