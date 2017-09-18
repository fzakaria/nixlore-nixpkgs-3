From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicale_infcloud: init
Date: Mon, 18 Sep 2017 12:27:15 +0000
Message-ID: <29525.rc139407160@nixpkgs.nixlore.dev>
In-Reply-To: <29525.patch.a9f8207f9f0b@nixpkgs.nixlore.dev>
References: <29525@nixpkgs.nixlore.dev> <29525.patch.a9f8207f9f0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29525#discussion_r139407160
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/radicale_infcloud/default.nix b/pkgs/development/python-modules/radicale_infcloud/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Unrud";
> +    repo = "RadicaleInfCloud";
> +    rev = version;
> +    sha256 = "1c9ql9nv8kwi791akwzd19dcqzd916i7yxzbnrismzw4f5bhgzsk";
> +  };
> +
> +  doCheck = false; # Tries to import radicale, circular dependency

But radicale does not depend on this, right?
How does the circular dependency happen?
