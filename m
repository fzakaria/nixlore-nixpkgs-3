From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oq: init at 1.0.2
Date: Thu, 05 Dec 2019 16:50:14 +0000
Message-ID: <75042.rc354428111@nixpkgs.nixlore.dev>
In-Reply-To: <75042.patch.c28f6fce9948@nixpkgs.nixlore.dev>
References: <75042@nixpkgs.nixlore.dev> <75042.patch.c28f6fce9948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75042#discussion_r354428111
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/oq/default.nix b/pkgs/development/tools/oq/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Blacksmoke16";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0wc1wdvqybgybq09dr78b93mdyvr7avya5w8kffbv8p4i9yyrfn4";
> +  };
> +
> +  buildInputs = [ libxml2 ];

Consider adding `jq` to buildInputs or propagatedBuildInputs 

(I'm not too sure about how $PATH is handled in crystal packaging)
