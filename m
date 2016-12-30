From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remarshal: 0.3.0 -> 0.6.0
Date: Fri, 30 Dec 2016 11:14:39 +0000
Message-ID: <21523.rc94220290@nixpkgs.nixlore.dev>
In-Reply-To: <21523.patch.db90dd8de2e2@nixpkgs.nixlore.dev>
References: <21523@nixpkgs.nixlore.dev> <21523.patch.db90dd8de2e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21523#discussion_r94220290
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5868,7 +5868,7 @@ in {
>        sha256 = "1v9j9fmf8g911yg6k01xa2db6dx3wv73zkk7fncsj7vagjqgs20l";
>      };
>  
> -    propagatedBuildInputs = with self; [ self.six ];
> +    propagatedBuildInputs = with self; [ six ];

Please remove this unrelated change as it can cause trouble in the future with cherry-picking.
