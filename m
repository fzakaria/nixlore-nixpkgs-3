From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] django_1_7: remove
Date: Mon, 10 Apr 2017 10:37:22 +0000
Message-ID: <24780.rc110623378@nixpkgs.nixlore.dev>
In-Reply-To: <24780.rc110622033@nixpkgs.nixlore.dev>
References: <24780@nixpkgs.nixlore.dev> <24780.rc110622033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24780#discussion_r110623378
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10597,7 +10572,7 @@ in {
>        sha256 = "0wxvpmjdzk0aajk33y4himn3wqjx7k0aqlka9j8ay3yfav78bdq0";
>      };
>  
> -    propagatedBuildInputs = with self; [ django_1_7 ];
> +    propagatedBuildInputs = with self; [ django_1_8 ];

we really should not depend on explicit versions. Packages that use a version of django or pytest should use just the main django or pytest attribute and not a specific attribute.
