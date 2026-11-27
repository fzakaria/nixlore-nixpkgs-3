From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpgframework: init at 5.6.1; commlink6: init at 1.14.0
Date: Fri, 27 Nov 2026 15:04:40 +0000
Message-ID: <589177.rc4720937545@nixpkgs.nixlore.dev>
In-Reply-To: <589177.patch.84da4632f6ff@nixpkgs.nixlore.dev>
References: <589177@nixpkgs.nixlore.dev> <589177.patch.84da4632f6ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589177#discussion_r4720937545
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127150440.-NXCgmxLIYz1IvCHa8P4oohSYyolEzkgNJVORrC5Ues@z>

> diff --git a/pkgs/by-name/rp/rpgframework/package.nix b/pkgs/by-name/rp/rpgframework/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    homepage = "https://www.rpgframework.de";
> +    downloadPage = "https://bitbucket.org/rpgframework-cloud/rpgframework/src/master/";
> +    license = lib.licenses.gpl2Only;
> +    maintainers = with lib.maintainers; [ guelakais ];
> +    platforms = with lib.platforms; [
> +      linux
> +      windows
> +    ];

I'm a bit surprised by this: typically I wouldn't expect to see a `platforms` definition without some explanation about _why_ we're specifying platforms. `windows`, in particular, is an odd entry, given AFAIK there's currently no way to get Nixpkgs to work on Windows.
