From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ell: 0.21 -> 0.22, iwd: 0.19 -> 0.20, add myself to maintainers
Date: Thu, 05 Sep 2019 03:37:21 +0000
Message-ID: <68063.rc321062251@nixpkgs.nixlore.dev>
In-Reply-To: <68063.patch.208fa6be8e92@nixpkgs.nixlore.dev>
References: <68063@nixpkgs.nixlore.dev> <68063.patch.208fa6be8e92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68063#discussion_r321062251
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iwd/default.nix b/pkgs/os-specific/linux/iwd/default.nix
> @@ -3,14 +3,16 @@
> [...]
>    src = fetchgit {
>      url = https://git.kernel.org/pub/scm/network/wireless/iwd.git;
>      rev = version;
> -    sha256 = "0848r06bnx5k6wlmy425hljc3f03x9xx0r83vdvf630jryc9llmz";
> +    sha256 = "03ca47d4hn28vkf5fr6ck1gz5py4lm1pw3nw9s1ckw7cqxw961sf";
>    };
>  
> +  patches = [ ./revert-create-dirs-on-install.patch ];

please fetch the patch instead of inlining.
