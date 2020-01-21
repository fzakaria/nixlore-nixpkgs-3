From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] platformio: 4.0.3 -> 4.1.0
Date: Tue, 21 Jan 2020 01:13:08 +0000
Message-ID: <78056.rc368773486@nixpkgs.nixlore.dev>
In-Reply-To: <78056@nixpkgs.nixlore.dev>
References: <78056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78056#discussion_r368773486
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marshmallow/2.nix b/pkgs/development/python-modules/marshmallow/2.nix
> @@ -0,0 +1,27 @@
> [...]
> +    inherit pname version;
> +    sha256 = "19yb2936ay2fc9aby4lyzscipf9gd9lk0zwjy7wm3b5j84pqj87f";
> +  };
> +
> +  propagatedBuildInputs = [ dateutil simplejson ];
> +
> +  doCheck = false;
> +}

we cannot have different versions of the same package in python packages, it will subtly break things as either ver3 or ver2 will get loaded first, but never the right one for all cases.

If you need this just for the platformio application, please move into a marshmallow.nix alongside the application and use an override similar to aws-sam-cli
