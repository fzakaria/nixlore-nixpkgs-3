From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] papis: 0.5.2 -> 0.5.3
Date: Wed, 21 Feb 2018 13:22:36 +0000
Message-ID: <35252.rc169633650@nixpkgs.nixlore.dev>
In-Reply-To: <35252.patch.00c59077e215@nixpkgs.nixlore.dev>
References: <35252@nixpkgs.nixlore.dev> <35252.patch.00c59077e215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35252#discussion_r169633650
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/papis/default.nix b/pkgs/tools/misc/papis/default.nix
> @@ -1,40 +1,53 @@
> [...]
> -    sha256 = "0cw6ajdaknijka3j2bkkkn0bcxqifk825kq0a0rdbbmc6661pgxb";
> +    sha256 = "1yc4ilb7bw099pi2vwawyf8mi0n1kp87wgwgwcwc841ibq62q8ic";
>    };
>  
> -  postPatch = "sed -i 's/configparser>=3.0.0/# configparser>=3.0.0/' setup.py";
> +  postPatch = ''
> +      sed -i 's/configparser>=3.0.0/# configparser>=3.0.0/' setup.py
> +      patchShebangs tests

indentation
