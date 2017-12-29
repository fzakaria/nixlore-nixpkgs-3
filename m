From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcvrack: init at 0.5.1
Date: Fri, 29 Dec 2017 14:59:10 +0000
Message-ID: <33132.rc159069844@nixpkgs.nixlore.dev>
In-Reply-To: <33132.rc159023370@nixpkgs.nixlore.dev>
References: <33132@nixpkgs.nixlore.dev> <33132.rc159023370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33132#discussion_r159069844
X-GitHub-Login: mrVanDalo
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

I tried that, but I couldn't make it work. For example I need the `pluginFundamental` variable later in the patch phase, I don't know how to dynamically create variables and such. If this would be Haskell I would know how to do it.
