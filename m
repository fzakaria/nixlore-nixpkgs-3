From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pynagsystemd: init at 1.2.0 and dependencies
Date: Sun, 29 Dec 2019 13:46:17 +0000
Message-ID: <76641.rc361851108@nixpkgs.nixlore.dev>
In-Reply-To: <76641.patch.d22164b49a50@nixpkgs.nixlore.dev>
References: <76641@nixpkgs.nixlore.dev> <76641.patch.d22164b49a50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76641#discussion_r361851108
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nagiosplugin/default.nix b/pkgs/development/python-modules/nagiosplugin/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  version = "1.3.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1vr3zy0zfvbrqc4nf81zxv4gs2q82sv5sjamdm4573ld529mk2nv";
> +  };
> +
> +  buildInputs = [ twine ];

How is twine used? We basically never add Python modules as `buildInputs`.
