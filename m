From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Tue, 22 Jan 2019 15:49:32 +0000
Message-ID: <54425.rc249839015@nixpkgs.nixlore.dev>
In-Reply-To: <54425.rc249593432@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.rc249593432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249839015
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sr-ht/core.nix b/pkgs/applications/version-management/sr-ht/core.nix
> @@ -0,0 +1,61 @@
> [...]
> +    requests
> +    beautifulsoup4
> +    pgpy
> +    misaka
> +    pygments
> +
> +    sassc
> +    nodejs-11_x

No, because there might some package depending on e.g. sr-ht-git but not requiring them. You should put them in each package's `buildInputs`.
