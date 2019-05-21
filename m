From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adds nodejs_latest packages
Date: Tue, 21 May 2019 22:27:05 +0000
Message-ID: <61838.rc286249020@nixpkgs.nixlore.dev>
In-Reply-To: <61838.patch.4f0a2d5db816@nixpkgs.nixlore.dev>
References: <61838@nixpkgs.nixlore.dev> <61838.patch.4f0a2d5db816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61838#discussion_r286249020
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4184,6 +4184,13 @@ in
>      enableNpm = false;
>      openssl = openssl_1_1;
>    };
> +  nodejs-latest = callPackage ../development/web/nodejs/v12.nix {
> +    openssl = openssl_1_1;
> +  };

Would probably be neater to do this as in https://github.com/NixOS/nixpkgs/blob/86bd1d6dedb271f59e9ef42fa8da2ad2521aab0d/pkgs/top-level/all-packages.nix#L15428
