From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftclient: init at 3.6.0
Date: Mon, 10 Dec 2018 15:19:26 +0000
Message-ID: <51815.rc240251550@nixpkgs.nixlore.dev>
In-Reply-To: <51815.patch.35aab266e3f6@nixpkgs.nixlore.dev>
References: <51815@nixpkgs.nixlore.dev> <51815.patch.35aab266e3f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51815#discussion_r240251550
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/swiftclient/default.nix b/pkgs/tools/admin/swiftclient/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0sv6z72zdwzwdjng0djk3l2maryn9pz3khf69yq5ig2ycz8hh0qv";
> +  };
> +
> +  propagatedBuildInputs = [ requests six pbr ];
> +
> +  doCheck = false;

Why have tests been disabled? 
We prefer to almost always enable tests if we can.
