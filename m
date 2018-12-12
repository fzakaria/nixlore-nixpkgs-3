From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftclient: init at 3.6.0
Date: Wed, 12 Dec 2018 09:11:34 +0000
Message-ID: <51815.rc240930605@nixpkgs.nixlore.dev>
In-Reply-To: <51815.rc240251550@nixpkgs.nixlore.dev>
References: <51815@nixpkgs.nixlore.dev> <51815.rc240251550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51815#discussion_r240930605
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

I see. Can you add a comment with which ones are not in nixpkgs? 
That way someone could package them in the future if they wanted to enable tests for this.
