From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.py3status: 3.0 -> 3.5
Date: Mon, 17 Jul 2017 12:40:38 +0000
Message-ID: <26965.rc127696562@nixpkgs.nixlore.dev>
In-Reply-To: <26965.patch.6220d91564a4@nixpkgs.nixlore.dev>
References: <26965@nixpkgs.nixlore.dev> <26965.patch.6220d91564a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26965#discussion_r127696562
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9217,15 +9217,16 @@ in {
> [...]
>        repo = "py3status";
>        rev = version;
> -      sha256 = "1mnl0rfbnimcpp7q9hva0x9jfa58j4nc27r9kvaii8869kzssw48";
> +      sha256 = "1fapcq2yqc4kc2nlvg3cpypy3fiykphzjp52yjjfr2wrvr0wjyxz";
>      };
> -    propagatedBuildInputs = with self; [ requests ];
> +    propagatedBuildInputs = with self; [ requests dbus-python pkgs.file ];
> +    doCheck = false;

Why do you disable tests?
