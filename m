From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gcsfuse: init at v0.19.0
Date: Mon, 26 Sep 2016 18:33:05 +0000
Message-ID: <18980.rc80541825@nixpkgs.nixlore.dev>
In-Reply-To: <18980.patch.3f61b437ef49@nixpkgs.nixlore.dev>
References: <18980@nixpkgs.nixlore.dev> <18980.patch.3f61b437ef49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18980#discussion_r80541825
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/gcsfuse/default.nix b/pkgs/tools/filesystems/gcsfuse/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchgit {
> +    inherit rev;
> +    url = "https://github.com/googlecloudplatform/gcsfuse";
> +    sha256 = "1lj9czippsgkhr8y3r7vwxgc8i952v76v1shdv10p43gsxwyyi9a";
> +  };
> +
> +  # Fully vendored, apparently.
> +  goDeps = null;

To be very nit-picky can you remove "apparently" isn't not necessary.

Also the current practice appears to be just not providing this field. I would prefer the constancy..
