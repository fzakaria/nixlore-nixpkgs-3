From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcvrack: init at 0.5.1
Date: Fri, 29 Dec 2017 03:59:58 +0000
Message-ID: <33132.rc159023370@nixpkgs.nixlore.dev>
In-Reply-To: <33132.patch.7794ef2dba64@nixpkgs.nixlore.dev>
References: <33132@nixpkgs.nixlore.dev> <33132.patch.7794ef2dba64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33132#discussion_r159023370
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vcvrack/default.nix b/pkgs/applications/audio/vcvrack/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +    url    = "https://github.com/${githubUser}/Rack.git";
> +    rev    = "2c17b654afc7e5c6e8e70f41df9dd3f8ad9dde24";
> +    sha256 = "0zy1splbir50iz12vlpxbpix1qx6lrjmqyb4fy7nz03sz8dij59a";
> +  };
> +
> +  # fetch Plugins
> +  # -------------
> +  pluginFundamental = fetchgit {

If you define this in a single attrset `plugins`, you can easily iterate through it later in `prePatch`.
