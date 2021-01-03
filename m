From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Sun, 03 Jan 2021 03:50:36 +0000
Message-ID: <85827.rc550951749@nixpkgs.nixlore.dev>
In-Reply-To: <85827.patch.30b58c9cdf7e@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev> <85827.patch.30b58c9cdf7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#discussion_r550951749
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/resholve-package.nix b/pkgs/development/misc/resholve/resholve-package.nix
> @@ -0,0 +1,128 @@
> [...]
> +   *     epilogue = file;
> +   *     # extra command-line flags passed to resholve; generally this API
> +   *     # should align with what resholve supports, but flags may help if
> +   *     # you need to override the version of resholve.
> +   *     flags = [ ];
> +   *   };
> +   * }
> +   */

This doesn't seem like a terribly common idiom for similar functions. I don't expect this will actually stay in this file beyond the near term (I assume this will need to be explained at more length in the nixpkgs manual as it stabilizes), but I did want to leave some breadcrumbs.
