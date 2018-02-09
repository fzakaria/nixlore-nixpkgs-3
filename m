From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] papis: init at 0.5.2 + dependencies
Date: Fri, 09 Feb 2018 15:17:25 +0000
Message-ID: <34761.rc167254470@nixpkgs.nixlore.dev>
In-Reply-To: <34761.patch.dd4144ed62eb@nixpkgs.nixlore.dev>
References: <34761@nixpkgs.nixlore.dev> <34761.patch.dd4144ed62eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34761#discussion_r167254470
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/papis/default.nix b/pkgs/tools/misc/papis/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "alejandrogallo";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0cw6ajdaknijka3j2bkkkn0bcxqifk825kq0a0rdbbmc6661pgxb";
> +  };
> +
> +  preConfigure = "sed -i 's/configparser>=3.0.0/# configparser>=3.0.0/' setup.py";

postPatch
