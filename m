From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocrmypdf: init
Date: Fri, 02 Aug 2019 20:04:51 +0000
Message-ID: <65775.rc310279522@nixpkgs.nixlore.dev>
In-Reply-To: <65775.rc310025503@nixpkgs.nixlore.dev>
References: <65775@nixpkgs.nixlore.dev> <65775.rc310025503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65775#discussion_r310279522
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-helpers-namespace/default.nix b/pkgs/development/python-modules/pytest-helpers-namespace/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "${pname}";
> +    rev = "v${version}";
> +    sha256 = "0z9f25d2wpf3lnqzmmnrlvl5b1f7kqwjjf4nzs9x2bpf91s5zny1";
> +  };
> +
> +  propagatedBuildInputs = [ pytest ];
> +
> +  doCheck = false;

Added a comment. It's due to conflicting pytest versions between what works for this and what is required for pikepdf to work.
