From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] highfive: init at 2.2
Date: Tue, 31 Mar 2020 03:17:25 +0000
Message-ID: <78947.rc400618726@nixpkgs.nixlore.dev>
In-Reply-To: <78947.patch.473990efd77d@nixpkgs.nixlore.dev>
References: <78947@nixpkgs.nixlore.dev> <78947.patch.473990efd77d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78947#discussion_r400618726
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/highfive/default.nix b/pkgs/development/libraries/highfive/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    repo = "HighFive";
> +    rev = "4c70d818ed18231563fe49ff197d1c41054be592";
> +    sha256 = "02xy3c2ix3nw8109aw75ixj651knzc5rjqwqrxximm4hzwx09frk";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  propagatedBuildInputs = [ boost eigen hdf5 ];

unless these need to be propagated to child derivations, I think buildInputs is what you want
```suggestion
  buildInputs = [ boost eigen hdf5 ];
```
