From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vim-plugins: Added more vim plugins
Date: Thu, 30 May 2019 05:13:24 +0000
Message-ID: <56250.rc288860414@nixpkgs.nixlore.dev>
In-Reply-To: <56250.patch.554ee4e6b868@nixpkgs.nixlore.dev>
References: <56250@nixpkgs.nixlore.dev> <56250.patch.554ee4e6b868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56250#discussion_r288860414
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tabnine/default.nix b/pkgs/development/tools/tabnine/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +      sha256 = "caa86a00d0ede8485bf855276ac1b2e411a5e99de612696b137ea3519a8e4967";
> +      string = "x86_64-unknown-linux-gnu";
> +    };
> +    x86_64-darwin = {
> +      sha256 = "eb5ceb534629dcf5d57640bf672ea0d94ac02e264209ab3a29e6bda8a44d3b8f";
> +      string = "x86_64-apple-darwin";
> +    };
> +  }.${stdenv.hostPlatform.system} or (throw "Unsupported platform");

The throw is useful only if someone tries to fetch tabnine.src since the check should be done at the meta.platforms in general. Let's keep it
