From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pydub 0.16.7 -> 0.20.0
Date: Thu, 14 Sep 2017 07:28:56 +0000
Message-ID: <29351.rc138815889@nixpkgs.nixlore.dev>
In-Reply-To: <29351.patch.09a67b0dcbde@nixpkgs.nixlore.dev>
References: <29351@nixpkgs.nixlore.dev> <29351.patch.09a67b0dcbde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29351#discussion_r138815889
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3855,12 +3855,16 @@ in {
> [...]
> -      sha256 = "10rmbvsld5fni9wsvb7la8lblrglsnzd2l1159rcxqf6b8k441dx";
> +    version = "0.20.0";
> +    src = fetchPypi {
> +      inherit pname version;
> +      sha256 = "0hqsvvph6ks4kxj0m2q1xvl5bllqmpk78rlqpqhh79schl344xkv";
>      };
>  
> +    buildInputs = [ self.scipy pkgs.ffmpeg-full ];

Is scipy only needed during runtime?
